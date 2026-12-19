package com.example.engine

import com.android.tools.smali.dexlib2.AccessFlags
import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.ValueType
import com.android.tools.smali.dexlib2.iface.Annotation
import com.android.tools.smali.dexlib2.iface.ClassDef
import com.android.tools.smali.dexlib2.iface.Field
import com.android.tools.smali.dexlib2.iface.Method
import com.android.tools.smali.dexlib2.iface.debug.StartLocal
import com.android.tools.smali.dexlib2.iface.instruction.Instruction
import com.android.tools.smali.dexlib2.iface.instruction.NarrowLiteralInstruction
import com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction
import com.android.tools.smali.dexlib2.iface.instruction.ThreeRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.TwoRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.VariableRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.WideLiteralInstruction
import com.android.tools.smali.dexlib2.iface.instruction.formats.ArrayPayload
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction10x
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction11x
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction21t
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction22t
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction31t
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction35c
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction3rc
import com.android.tools.smali.dexlib2.iface.instruction.formats.PackedSwitchPayload
import com.android.tools.smali.dexlib2.iface.instruction.formats.SparseSwitchPayload
import com.android.tools.smali.dexlib2.iface.reference.FieldReference
import com.android.tools.smali.dexlib2.iface.reference.MethodReference
import com.android.tools.smali.dexlib2.iface.reference.StringReference
import com.android.tools.smali.dexlib2.iface.reference.TypeReference
import com.android.tools.smali.dexlib2.iface.value.AnnotationEncodedValue
import com.android.tools.smali.dexlib2.iface.value.ArrayEncodedValue
import com.android.tools.smali.dexlib2.iface.value.BooleanEncodedValue
import com.android.tools.smali.dexlib2.iface.value.ByteEncodedValue
import com.android.tools.smali.dexlib2.iface.value.CharEncodedValue
import com.android.tools.smali.dexlib2.iface.value.DoubleEncodedValue
import com.android.tools.smali.dexlib2.iface.value.EncodedValue
import com.android.tools.smali.dexlib2.iface.value.EnumEncodedValue
import com.android.tools.smali.dexlib2.iface.value.FieldEncodedValue
import com.android.tools.smali.dexlib2.iface.value.FloatEncodedValue
import com.android.tools.smali.dexlib2.iface.value.IntEncodedValue
import com.android.tools.smali.dexlib2.iface.value.LongEncodedValue
import com.android.tools.smali.dexlib2.iface.value.MethodEncodedValue
import com.android.tools.smali.dexlib2.iface.value.NullEncodedValue
import com.android.tools.smali.dexlib2.iface.value.ShortEncodedValue
import com.android.tools.smali.dexlib2.iface.value.StringEncodedValue
import com.android.tools.smali.dexlib2.iface.value.TypeEncodedValue
import java.util.TreeSet

object DexJavaDecompiler {

    fun decompileClass(classDef: ClassDef): String {
        val sb = StringBuilder()
        val imports = TreeSet<String>()
        val rawDesc = classDef.type
        val fullName = descriptorToDotName(rawDesc)
        val pkgName = fullName.substringBeforeLast('.', "")
        val simpleClassName = fullName.substringAfterLast('.')

        // Collect imports from superclass, interfaces, fields, and methods
        classDef.superclass?.let { collectImport(it, pkgName, imports) }
        classDef.interfaces.forEach { collectImport(it, pkgName, imports) }
        classDef.fields.forEach { f -> collectImport(f.type, pkgName, imports) }
        classDef.methods.forEach { m ->
            collectImport(m.returnType, pkgName, imports)
            m.parameterTypes.forEach { p -> collectImport(p.toString(), pkgName, imports) }
        }

        if (pkgName.isNotBlank()) {
            sb.appendLine("package $pkgName;")
            sb.appendLine()
        }
        if (imports.isNotEmpty()) {
            imports.take(60).forEach { imp -> sb.appendLine("import $imp;") }
            sb.appendLine()
        }

        classDef.sourceFile?.takeIf { it.isNotBlank() }?.let {
            sb.appendLine("// Source file: $it")
        }

        formatAnnotations(classDef.annotations, "", pkgName, sb)

        val mods = formatClassModifiers(classDef.accessFlags)
        val kind = when {
            AccessFlags.INTERFACE.isSet(classDef.accessFlags) -> "interface"
            AccessFlags.ENUM.isSet(classDef.accessFlags) -> "enum"
            else -> "class"
        }
        sb.append("$mods$kind $simpleClassName")

        val superShort = classDef.superclass?.let { shortType(it, pkgName) }
        if (!superShort.isNullOrBlank() && superShort != "Object" && kind == "class") {
            sb.append(" extends $superShort")
        }
        if (classDef.interfaces.isNotEmpty()) {
            val kw = if (kind == "interface") "extends" else "implements"
            sb.append(" $kw ${classDef.interfaces.joinToString(", ") { shortType(it, pkgName) }}")
        }
        sb.appendLine(" {")

        val allFields = classDef.fields.toList()
        if (allFields.isNotEmpty()) {
            sb.appendLine()
            for (field in allFields) {
                appendField(field, pkgName, sb)
            }
        }

        val allMethods = classDef.methods.toList()
        for (method in allMethods) {
            sb.appendLine()
            appendMethod(method, simpleClassName, pkgName, sb)
        }

        sb.appendLine("}")
        return sb.toString()
    }

    private fun appendField(field: Field, pkgName: String, sb: StringBuilder) {
        formatAnnotations(field.annotations, "    ", pkgName, sb)
        val mods = formatMemberModifiers(field.accessFlags)
        val typeName = shortType(field.type, pkgName)
        val init = field.initialValue?.let { " = ${formatEncodedValue(it, pkgName)}" }.orEmpty()
        sb.appendLine("    $mods$typeName ${field.name}$init;")
    }

    private fun appendMethod(method: Method, simpleClassName: String, pkgName: String, sb: StringBuilder) {
        formatAnnotations(method.annotations, "    ", pkgName, sb)
        val isStatic = AccessFlags.STATIC.isSet(method.accessFlags)
        val isAbstract = AccessFlags.ABSTRACT.isSet(method.accessFlags)
        val isNative = AccessFlags.NATIVE.isSet(method.accessFlags)
        val isBridge = AccessFlags.BRIDGE.isSet(method.accessFlags)
        val mods = formatMemberModifiers(method.accessFlags)

        val impl = method.implementation
        val debugNames = mutableMapOf<Int, String>()
        if (impl != null) {
            for (dbg in impl.debugItems) {
                if (dbg is StartLocal && !dbg.name.isNullOrBlank()) {
                    debugNames[dbg.register] = dbg.name!!
                }
            }
        }

        // Build parameter signature & initial register values
        val totalRegs = impl?.registerCount ?: 0
        val paramRegCount = method.parameters.sumOf { p ->
            if (p.type == "J" || p.type == "D") 2 else 1
        } + if (isStatic) 0 else 1
        val firstParamReg = (totalRegs - paramRegCount).coerceAtLeast(0)

        val regExpr = mutableMapOf<Int, String>()
        var cursorReg = firstParamReg
        if (!isStatic) {
            regExpr[cursorReg] = "this"
            cursorReg++
        }

        val paramDecls = mutableListOf<String>()
        method.parameters.forEachIndexed { idx, param ->
            val pType = shortType(param.type, pkgName)
            val pName = param.name?.takeIf { it.isNotBlank() }
                ?: debugNames[cursorReg]?.takeIf { it.isNotBlank() }
                ?: "arg$idx"
            paramDecls.add("$pType $pName")
            regExpr[cursorReg] = pName
            cursorReg += if (param.type == "J" || param.type == "D") 2 else 1
        }

        val header = when (method.name) {
            "<clinit>" -> "    static"
            "<init>" -> "    $mods$simpleClassName(${paramDecls.joinToString(", ")})"
            else -> {
                val ret = shortType(method.returnType, pkgName)
                val bridgeComment = if (isBridge) "/* bridge */ " else ""
                "    $bridgeComment$mods$ret ${method.name}(${paramDecls.joinToString(", ")})"
            }
        }

        if (impl == null || isAbstract || isNative) {
            sb.appendLine("$header;")
            return
        }

        sb.appendLine("$header {")
        decompileMethodBody(impl.instructions.toList(), impl, regExpr, pkgName, sb)
        sb.appendLine("    }")
    }

    private fun decompileMethodBody(
        instructions: List<Instruction>,
        impl: com.android.tools.smali.dexlib2.iface.MethodImplementation,
        regExpr: MutableMap<Int, String>,
        pkgName: String,
        sb: StringBuilder
    ) {
        // Map code offsets to labels & payloads
        val offsetOfIndex = IntArray(instructions.size)
        val indexByOffset = mutableMapOf<Int, Int>()
        val payloads = mutableMapOf<Int, Instruction>()
        var off = 0
        for (i in instructions.indices) {
            offsetOfIndex[i] = off
            indexByOffset[off] = i
            val insn = instructions[i]
            if (insn is PackedSwitchPayload || insn is SparseSwitchPayload || insn is ArrayPayload) {
                payloads[off] = insn
            }
            off += insn.codeUnits
        }

        // Track jump targets for readable labels
        val jumpTargets = TreeSet<Int>()
        for (i in instructions.indices) {
            when (val insn = instructions[i]) {
                is Instruction21t -> jumpTargets.add(offsetOfIndex[i] + insn.codeOffset)
                is Instruction22t -> jumpTargets.add(offsetOfIndex[i] + insn.codeOffset)
                is Instruction31t -> {
                    val targetOff = offsetOfIndex[i] + insn.codeOffset
                    val payload = payloads[targetOff]
                    if (payload is PackedSwitchPayload) {
                        payload.switchElements.forEach { jumpTargets.add(offsetOfIndex[i] + it.offset) }
                    } else if (payload is SparseSwitchPayload) {
                        payload.switchElements.forEach { jumpTargets.add(offsetOfIndex[i] + it.offset) }
                    }
                }
                else -> if (insn.opcode == Opcode.GOTO || insn.opcode == Opcode.GOTO_16 || insn.opcode == Opcode.GOTO_32) {
                    val offProp = (insn as? com.android.tools.smali.dexlib2.iface.instruction.OffsetInstruction)?.codeOffset ?: 0
                    jumpTargets.add(offsetOfIndex[i] + offProp)
                }
            }
        }

        // Map try-catch regions
        val tryStarts = impl.tryBlocks.groupBy { it.startCodeAddress }
        val catchStarts = impl.tryBlocks.flatMap { tb ->
            tb.exceptionHandlers.map { h -> h.handlerCodeAddress to (h.exceptionType ?: "Ljava/lang/Throwable;") }
        }.groupBy({ it.first }, { it.second })

        var pendingNewInstance: Pair<Int, String>? = null
        var lastInvokeResult: String? = null
        var emitted = 0

        for (i in instructions.indices) {
            val insn = instructions[i]
            val curOff = offsetOfIndex[i]
            if (insn is PackedSwitchPayload || insn is SparseSwitchPayload || insn is ArrayPayload) continue

            if (curOff in tryStarts) {
                sb.appendLine("        try { // block @0x${curOff.toString(16)}")
            }
            catchStarts[curOff]?.forEach { exType ->
                sb.appendLine("        } catch (${shortType(exType, pkgName)} ex) { // @0x${curOff.toString(16)}")
            }
            if (curOff in jumpTargets) {
                sb.appendLine("        label_${curOff.toString(16)}:")
            }

            if (emitted >= 800) {
                sb.appendLine("        // ... (${instructions.size - i} remaining instructions truncated for mobile view)")
                break
            }

            fun reg(r: Int): String = regExpr[r] ?: "v$r"

            when (insn.opcode) {
                Opcode.NOP -> Unit
                Opcode.MOVE, Opcode.MOVE_FROM16, Opcode.MOVE_16,
                Opcode.MOVE_WIDE, Opcode.MOVE_WIDE_FROM16, Opcode.MOVE_WIDE_16,
                Opcode.MOVE_OBJECT, Opcode.MOVE_OBJECT_FROM16, Opcode.MOVE_OBJECT_16 -> {
                    val two = insn as TwoRegisterInstruction
                    regExpr[two.registerA] = reg(two.registerB)
                }
                Opcode.MOVE_RESULT, Opcode.MOVE_RESULT_WIDE, Opcode.MOVE_RESULT_OBJECT -> {
                    val one = insn as OneRegisterInstruction
                    val resName = "tmp_${curOff.toString(16)}"
                    if (!lastInvokeResult.isNullOrBlank()) {
                        sb.appendLine("        var $resName = $lastInvokeResult;")
                        regExpr[one.registerA] = resName
                        lastInvokeResult = null
                    } else {
                        regExpr[one.registerA] = reg(one.registerA)
                    }
                    emitted++
                }
                Opcode.MOVE_EXCEPTION -> {
                    val one = insn as OneRegisterInstruction
                    regExpr[one.registerA] = "ex"
                }
                Opcode.RETURN_VOID -> {
                    sb.appendLine("        return;")
                    emitted++
                }
                Opcode.RETURN, Opcode.RETURN_WIDE, Opcode.RETURN_OBJECT -> {
                    val one = insn as OneRegisterInstruction
                    sb.appendLine("        return ${reg(one.registerA)};")
                    emitted++
                }
                Opcode.CONST_4, Opcode.CONST_16, Opcode.CONST, Opcode.CONST_HIGH16 -> {
                    val one = insn as OneRegisterInstruction
                    val lit = (insn as NarrowLiteralInstruction).narrowLiteral
                    regExpr[one.registerA] = if (lit in -9..999) lit.toString() else "0x${Integer.toHexString(lit)}"
                }
                Opcode.CONST_WIDE_16, Opcode.CONST_WIDE_32, Opcode.CONST_WIDE, Opcode.CONST_WIDE_HIGH16 -> {
                    val one = insn as OneRegisterInstruction
                    val lit = (insn as WideLiteralInstruction).wideLiteral
                    regExpr[one.registerA] = "${lit}L"
                }
                Opcode.CONST_STRING, Opcode.CONST_STRING_JUMBO -> {
                    val one = insn as OneRegisterInstruction
                    val str = ((insn as ReferenceInstruction).reference as? StringReference)?.string.orEmpty()
                    regExpr[one.registerA] = "\"${escapeJavaString(str)}\""
                }
                Opcode.CONST_CLASS -> {
                    val one = insn as OneRegisterInstruction
                    val t = ((insn as ReferenceInstruction).reference as? TypeReference)?.type.orEmpty()
                    regExpr[one.registerA] = "${shortType(t, pkgName)}.class"
                }
                Opcode.NEW_INSTANCE -> {
                    val one = insn as OneRegisterInstruction
                    val t = ((insn as ReferenceInstruction).reference as? TypeReference)?.type.orEmpty()
                    val typeSimple = shortType(t, pkgName)
                    pendingNewInstance = one.registerA to typeSimple
                    regExpr[one.registerA] = "new $typeSimple()"
                }
                Opcode.NEW_ARRAY -> {
                    val two = insn as TwoRegisterInstruction
                    val t = ((insn as ReferenceInstruction).reference as? TypeReference)?.type.orEmpty()
                    val base = shortType(t, pkgName).removeSuffix("[]")
                    val arrName = "arr_${curOff.toString(16)}"
                    sb.appendLine("        $base[] $arrName = new $base[${reg(two.registerB)}];")
                    regExpr[two.registerA] = arrName
                    emitted++
                }
                Opcode.FILL_ARRAY_DATA -> {
                    val one = insn as Instruction31t
                    val target = curOff + one.codeOffset
                    val payload = payloads[target] as? ArrayPayload
                    if (payload != null) {
                        val vals = payload.arrayElements.take(16).joinToString(", ") { it.toString() }
                        val more = if (payload.arrayElements.size > 16) ", ..." else ""
                        sb.appendLine("        // fill ${reg(one.registerA)} = { $vals$more };")
                        emitted++
                    }
                }
                Opcode.ARRAY_LENGTH -> {
                    val two = insn as TwoRegisterInstruction
                    regExpr[two.registerA] = "${reg(two.registerB)}.length"
                }
                Opcode.CHECK_CAST -> {
                    val one = insn as OneRegisterInstruction
                    val t = ((insn as ReferenceInstruction).reference as? TypeReference)?.type.orEmpty()
                    regExpr[one.registerA] = "((${shortType(t, pkgName)}) ${reg(one.registerA)})"
                }
                Opcode.INSTANCE_OF -> {
                    val two = insn as TwoRegisterInstruction
                    val t = ((insn as ReferenceInstruction).reference as? TypeReference)?.type.orEmpty()
                    regExpr[two.registerA] = "(${reg(two.registerB)} instanceof ${shortType(t, pkgName)})"
                }
                Opcode.THROW -> {
                    val one = insn as OneRegisterInstruction
                    sb.appendLine("        throw ${reg(one.registerA)};")
                    emitted++
                }
                Opcode.MONITOR_ENTER -> {
                    val one = insn as OneRegisterInstruction
                    sb.appendLine("        synchronized (${reg(one.registerA)}) {")
                    emitted++
                }
                Opcode.MONITOR_EXIT -> {
                    sb.appendLine("        }")
                    emitted++
                }
                Opcode.IGET, Opcode.IGET_WIDE, Opcode.IGET_OBJECT,
                Opcode.IGET_BOOLEAN, Opcode.IGET_BYTE, Opcode.IGET_CHAR, Opcode.IGET_SHORT -> {
                    val two = insn as TwoRegisterInstruction
                    val f = (insn as ReferenceInstruction).reference as FieldReference
                    regExpr[two.registerA] = "${reg(two.registerB)}.${f.name}"
                }
                Opcode.IPUT, Opcode.IPUT_WIDE, Opcode.IPUT_OBJECT,
                Opcode.IPUT_BOOLEAN, Opcode.IPUT_BYTE, Opcode.IPUT_CHAR, Opcode.IPUT_SHORT -> {
                    val two = insn as TwoRegisterInstruction
                    val f = (insn as ReferenceInstruction).reference as FieldReference
                    sb.appendLine("        ${reg(two.registerB)}.${f.name} = ${reg(two.registerA)};")
                    emitted++
                }
                Opcode.SGET, Opcode.SGET_WIDE, Opcode.SGET_OBJECT,
                Opcode.SGET_BOOLEAN, Opcode.SGET_BYTE, Opcode.SGET_CHAR, Opcode.SGET_SHORT -> {
                    val one = insn as OneRegisterInstruction
                    val f = (insn as ReferenceInstruction).reference as FieldReference
                    regExpr[one.registerA] = "${shortType(f.definingClass, pkgName)}.${f.name}"
                }
                Opcode.SPUT, Opcode.SPUT_WIDE, Opcode.SPUT_OBJECT,
                Opcode.SPUT_BOOLEAN, Opcode.SPUT_BYTE, Opcode.SPUT_CHAR, Opcode.SPUT_SHORT -> {
                    val one = insn as OneRegisterInstruction
                    val f = (insn as ReferenceInstruction).reference as FieldReference
                    sb.appendLine("        ${shortType(f.definingClass, pkgName)}.${f.name} = ${reg(one.registerA)};")
                    emitted++
                }
                Opcode.AGET, Opcode.AGET_WIDE, Opcode.AGET_OBJECT,
                Opcode.AGET_BOOLEAN, Opcode.AGET_BYTE, Opcode.AGET_CHAR, Opcode.AGET_SHORT -> {
                    val three = insn as ThreeRegisterInstruction
                    regExpr[three.registerA] = "${reg(three.registerB)}[${reg(three.registerC)}]"
                }
                Opcode.APUT, Opcode.APUT_WIDE, Opcode.APUT_OBJECT,
                Opcode.APUT_BOOLEAN, Opcode.APUT_BYTE, Opcode.APUT_CHAR, Opcode.APUT_SHORT -> {
                    val three = insn as ThreeRegisterInstruction
                    sb.appendLine("        ${reg(three.registerB)}[${reg(three.registerC)}] = ${reg(three.registerA)};")
                    emitted++
                }
                Opcode.INVOKE_VIRTUAL, Opcode.INVOKE_DIRECT, Opcode.INVOKE_STATIC,
                Opcode.INVOKE_INTERFACE, Opcode.INVOKE_SUPER,
                Opcode.INVOKE_VIRTUAL_RANGE, Opcode.INVOKE_DIRECT_RANGE, Opcode.INVOKE_STATIC_RANGE,
                Opcode.INVOKE_INTERFACE_RANGE, Opcode.INVOKE_SUPER_RANGE -> {
                    val mRef = (insn as ReferenceInstruction).reference as MethodReference
                    val argRegs = extractInvokeRegisters(insn)
                    val isStat = insn.opcode == Opcode.INVOKE_STATIC || insn.opcode == Opcode.INVOKE_STATIC_RANGE
                    val callArgs = mutableListOf<String>()
                    var k = if (isStat) 0 else 1
                    for (pt in mRef.parameterTypes) {
                        val rIdx = argRegs.getOrNull(k)
                        callArgs.add(if (rIdx != null) reg(rIdx) else "?")
                        k += if (pt.toString() == "J" || pt.toString() == "D") 2 else 1
                    }

                    val argsStr = callArgs.joinToString(", ")
                    val callExpr = if (mRef.name == "<init>") {
                        val targetReg = argRegs.firstOrNull()
                        val ctorType = shortType(mRef.definingClass, pkgName)
                        if (targetReg != null && pendingNewInstance?.first == targetReg) {
                            val newExpr = "new $ctorType($argsStr)"
                            val varName = "obj_${curOff.toString(16)}"
                            sb.appendLine("        $ctorType $varName = $newExpr;")
                            regExpr[targetReg] = varName
                            pendingNewInstance = null
                            emitted++
                            ""
                        } else if (insn.opcode == Opcode.INVOKE_DIRECT || insn.opcode == Opcode.INVOKE_DIRECT_RANGE) {
                            "super($argsStr)"
                        } else {
                            "new $ctorType($argsStr)"
                        }
                    } else if (isStat) {
                        "${shortType(mRef.definingClass, pkgName)}.${mRef.name}($argsStr)"
                    } else if (insn.opcode == Opcode.INVOKE_SUPER || insn.opcode == Opcode.INVOKE_SUPER_RANGE) {
                        "super.${mRef.name}($argsStr)"
                    } else {
                        val recv = argRegs.firstOrNull()?.let { reg(it) } ?: "obj"
                        "$recv.${mRef.name}($argsStr)"
                    }

                    if (callExpr.isNotBlank()) {
                        if (mRef.returnType == "V") {
                            sb.appendLine("        $callExpr;")
                            lastInvokeResult = null
                            emitted++
                        } else {
                            // Check if next instruction is move-result*
                            val next = instructions.getOrNull(i + 1)?.opcode
                            if (next == Opcode.MOVE_RESULT || next == Opcode.MOVE_RESULT_WIDE || next == Opcode.MOVE_RESULT_OBJECT) {
                                lastInvokeResult = callExpr
                            } else {
                                sb.appendLine("        $callExpr;")
                                emitted++
                            }
                        }
                    }
                }
                Opcode.GOTO, Opcode.GOTO_16, Opcode.GOTO_32 -> {
                    val offProp = (insn as? com.android.tools.smali.dexlib2.iface.instruction.OffsetInstruction)?.codeOffset ?: 0
                    val target = curOff + offProp
                    sb.appendLine("        goto label_${target.toString(16)};")
                    emitted++
                }
                Opcode.IF_EQ, Opcode.IF_NE, Opcode.IF_LT, Opcode.IF_GE, Opcode.IF_GT, Opcode.IF_LE -> {
                    val t = insn as Instruction22t
                    val opSym = when (insn.opcode) {
                        Opcode.IF_EQ -> "=="
                        Opcode.IF_NE -> "!="
                        Opcode.IF_LT -> "<"
                        Opcode.IF_GE -> ">="
                        Opcode.IF_GT -> ">"
                        else -> "<="
                    }
                    val target = curOff + t.codeOffset
                    sb.appendLine("        if (${reg(t.registerA)} $opSym ${reg(t.registerB)}) goto label_${target.toString(16)};")
                    emitted++
                }
                Opcode.IF_EQZ, Opcode.IF_NEZ, Opcode.IF_LTZ, Opcode.IF_GEZ, Opcode.IF_GTZ, Opcode.IF_LEZ -> {
                    val t = insn as Instruction21t
                    val opSym = when (insn.opcode) {
                        Opcode.IF_EQZ -> "== 0 / null"
                        Opcode.IF_NEZ -> "!= 0 / null"
                        Opcode.IF_LTZ -> "< 0"
                        Opcode.IF_GEZ -> ">= 0"
                        Opcode.IF_GTZ -> "> 0"
                        else -> "<= 0"
                    }
                    val target = curOff + t.codeOffset
                    sb.appendLine("        if (${reg(t.registerA)} $opSym) goto label_${target.toString(16)};")
                    emitted++
                }
                Opcode.PACKED_SWITCH, Opcode.SPARSE_SWITCH -> {
                    val sw = insn as Instruction31t
                    val targetOff = curOff + sw.codeOffset
                    val payload = payloads[targetOff]
                    sb.appendLine("        switch (${reg(sw.registerA)}) {")
                    when (payload) {
                        is PackedSwitchPayload -> payload.switchElements.take(20).forEach { el ->
                            sb.appendLine("            case ${el.key}: goto label_${(curOff + el.offset).toString(16)};")
                        }
                        is SparseSwitchPayload -> payload.switchElements.take(20).forEach { el ->
                            sb.appendLine("            case ${el.key}: goto label_${(curOff + el.offset).toString(16)};")
                        }
                    }
                    sb.appendLine("        }")
                    emitted++
                }
                else -> {
                    handleMathOrConversion(insn, ::reg, regExpr)
                }
            }
        }
    }

    private fun handleMathOrConversion(
        insn: Instruction,
        reg: (Int) -> String,
        regExpr: MutableMap<Int, String>
    ) {
        val opName = insn.opcode.name
        val sym = when {
            opName.startsWith("ADD_") -> "+"
            opName.startsWith("SUB_") -> "-"
            opName.startsWith("MUL_") -> "*"
            opName.startsWith("DIV_") -> "/"
            opName.startsWith("REM_") -> "%"
            opName.startsWith("AND_") -> "&"
            opName.startsWith("OR_") -> "|"
            opName.startsWith("XOR_") -> "^"
            opName.startsWith("SHL_") -> "<<"
            opName.startsWith("SHR_") -> ">>"
            opName.startsWith("USHR_") -> ">>>"
            else -> null
        }

        if (sym != null) {
            when (insn) {
                is ThreeRegisterInstruction -> regExpr[insn.registerA] = "(${reg(insn.registerB)} $sym ${reg(insn.registerC)})"
                is TwoRegisterInstruction -> {
                    val rhs = if (insn is NarrowLiteralInstruction) insn.narrowLiteral.toString() else reg(insn.registerB)
                    val lhs = if (opName.contains("_2ADDR")) reg(insn.registerA) else reg(insn.registerB)
                    regExpr[insn.registerA] = "($lhs $sym $rhs)"
                }
            }
            return
        }

        if (insn is TwoRegisterInstruction) {
            when {
                opName.startsWith("NEG_") -> regExpr[insn.registerA] = "(-${reg(insn.registerB)})"
                opName.startsWith("NOT_") -> regExpr[insn.registerA] = "(~${reg(insn.registerB)})"
                opName.endsWith("_TO_INT") -> regExpr[insn.registerA] = "((int) ${reg(insn.registerB)})"
                opName.endsWith("_TO_LONG") -> regExpr[insn.registerA] = "((long) ${reg(insn.registerB)})"
                opName.endsWith("_TO_FLOAT") -> regExpr[insn.registerA] = "((float) ${reg(insn.registerB)})"
                opName.endsWith("_TO_DOUBLE") -> regExpr[insn.registerA] = "((double) ${reg(insn.registerB)})"
                opName.endsWith("_TO_BYTE") -> regExpr[insn.registerA] = "((byte) ${reg(insn.registerB)})"
                opName.endsWith("_TO_CHAR") -> regExpr[insn.registerA] = "((char) ${reg(insn.registerB)})"
                opName.endsWith("_TO_SHORT") -> regExpr[insn.registerA] = "((short) ${reg(insn.registerB)})"
            }
        } else if (insn is ThreeRegisterInstruction && opName.startsWith("CMP")) {
            regExpr[insn.registerA] = "compare(${reg(insn.registerB)}, ${reg(insn.registerC)})"
        }
    }

    private fun extractInvokeRegisters(insn: Instruction): List<Int> = when (insn) {
        is Instruction35c -> listOf(
            insn.registerC, insn.registerD, insn.registerE, insn.registerF, insn.registerG
        ).take(insn.registerCount)
        is Instruction3rc -> (0 until insn.registerCount).map { insn.startRegister + it }
        is VariableRegisterInstruction -> emptyList()
        else -> emptyList()
    }

    private fun formatAnnotations(
        annotations: Set<Annotation>,
        indent: String,
        pkgName: String,
        sb: StringBuilder
    ) {
        for (ann in annotations) {
            val typeName = shortType(ann.type, pkgName)
            if (typeName == "Signature" || typeName == "Metadata" || typeName == "InnerClass" ||
                typeName == "EnclosingClass" || typeName == "EnclosingMethod" || typeName == "MemberClasses"
            ) continue
            val elements = ann.elements
            if (elements.isEmpty()) {
                sb.appendLine("$indent@$typeName")
            } else {
                val args = elements.joinToString(", ") { el ->
                    "${el.name} = ${formatEncodedValue(el.value, pkgName)}"
                }
                sb.appendLine("$indent@$typeName($args)")
            }
        }
    }

    private fun formatEncodedValue(v: EncodedValue, pkgName: String): String = when (v.valueType) {
        ValueType.STRING -> "\"${escapeJavaString((v as StringEncodedValue).value)}\""
        ValueType.INT -> (v as IntEncodedValue).value.toString()
        ValueType.LONG -> "${(v as LongEncodedValue).value}L"
        ValueType.FLOAT -> "${(v as FloatEncodedValue).value}f"
        ValueType.DOUBLE -> (v as DoubleEncodedValue).value.toString()
        ValueType.BOOLEAN -> (v as BooleanEncodedValue).value.toString()
        ValueType.BYTE -> (v as ByteEncodedValue).value.toString()
        ValueType.SHORT -> (v as ShortEncodedValue).value.toString()
        ValueType.CHAR -> "'${(v as CharEncodedValue).value}'"
        ValueType.NULL -> "null"
        ValueType.TYPE -> "${shortType((v as TypeEncodedValue).value, pkgName)}.class"
        ValueType.FIELD -> {
            val f = (v as FieldEncodedValue).value
            "${shortType(f.definingClass, pkgName)}.${f.name}"
        }
        ValueType.ENUM -> {
            val f = (v as EnumEncodedValue).value
            "${shortType(f.definingClass, pkgName)}.${f.name}"
        }
        ValueType.METHOD -> (v as MethodEncodedValue).value.name
        ValueType.ARRAY -> "{${(v as ArrayEncodedValue).value.joinToString(", ") { formatEncodedValue(it, pkgName) }}}"
        ValueType.ANNOTATION -> "@${shortType((v as AnnotationEncodedValue).type, pkgName)}"
        else -> v.toString()
    }

    private fun formatClassModifiers(flags: Int): String = buildString {
        if (AccessFlags.PUBLIC.isSet(flags)) append("public ")
        else if (AccessFlags.PRIVATE.isSet(flags)) append("private ")
        else if (AccessFlags.PROTECTED.isSet(flags)) append("protected ")
        if (AccessFlags.ABSTRACT.isSet(flags) && !AccessFlags.INTERFACE.isSet(flags)) append("abstract ")
        if (AccessFlags.FINAL.isSet(flags) && !AccessFlags.ENUM.isSet(flags)) append("final ")
    }

    private fun formatMemberModifiers(flags: Int): String = buildString {
        if (AccessFlags.PUBLIC.isSet(flags)) append("public ")
        else if (AccessFlags.PRIVATE.isSet(flags)) append("private ")
        else if (AccessFlags.PROTECTED.isSet(flags)) append("protected ")
        if (AccessFlags.STATIC.isSet(flags)) append("static ")
        if (AccessFlags.FINAL.isSet(flags)) append("final ")
        if (AccessFlags.ABSTRACT.isSet(flags)) append("abstract ")
        if (AccessFlags.SYNCHRONIZED.isSet(flags)) append("synchronized ")
        if (AccessFlags.NATIVE.isSet(flags)) append("native ")
        if (AccessFlags.VOLATILE.isSet(flags)) append("volatile ")
    }

    private fun collectImport(desc: String, currentPkg: String, imports: MutableSet<String>) {
        var clean = desc
        while (clean.startsWith("[")) clean = clean.substring(1)
        if (!clean.startsWith("L") || !clean.endsWith(";")) return
        val dot = descriptorToDotName(clean)
        val pkg = dot.substringBeforeLast('.', "")
        if (pkg.isNotBlank() && pkg != "java.lang" && pkg != currentPkg && !dot.contains('$')) {
            imports.add(dot)
        }
    }

    fun shortType(desc: String, currentPkg: String = ""): String {
        if (desc.isBlank()) return "void"
        if (desc.startsWith("[")) {
            return "${shortType(desc.substring(1), currentPkg)}[]"
        }
        return when (desc) {
            "V" -> "void"
            "Z" -> "boolean"
            "B" -> "byte"
            "S" -> "short"
            "C" -> "char"
            "I" -> "int"
            "J" -> "long"
            "F" -> "float"
            "D" -> "double"
            else -> {
                val dot = descriptorToDotName(desc)
                val pkg = dot.substringBeforeLast('.', "")
                if (pkg == "java.lang" || pkg == currentPkg) dot.substringAfterLast('.')
                else dot.substringAfterLast('.').ifBlank { dot }
            }
        }
    }

    fun descriptorToDotName(desc: String): String {
        if (desc.startsWith("L") && desc.endsWith(";")) {
            return desc.substring(1, desc.length - 1).replace('/', '.')
        }
        return desc.replace('/', '.')
    }

    private fun escapeJavaString(raw: String): String = buildString {
        for (c in raw) {
            when (c) {
                '\\' -> append("\\\\")
                '"' -> append("\\\"")
                '\n' -> append("\\n")
                '\r' -> append("\\r")
                '\t' -> append("\\t")
                else -> append(if (c.code < 32) "\\u%04x".format(c.code) else c)
            }
        }
    }
}
