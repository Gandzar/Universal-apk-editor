# ProGuard / R8 rules for APK Editor Master
-keepattributes *Annotation*
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-dontwarn com.android.tools.smali.**
-dontwarn org.antlr.runtime.**
