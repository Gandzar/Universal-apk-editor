package com.example.ui.theme

import android.app.Activity
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.SideEffect
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.core.view.WindowCompat
import com.example.R

val SpaceGroteskFamily = FontFamily(Font(R.font.space_grotesk, FontWeight.Normal))
val PlusJakartaSansFamily = FontFamily(Font(R.font.plus_jakarta_sans, FontWeight.Normal))
val JetBrainsMonoFamily = FontFamily(Font(R.font.jetbrains_mono, FontWeight.Normal))

// Faithful APK Editor Master palette tokens from specification section 2
object OriginalPalette {
    val ColorPrimary = Color(0xFF008577)
    val ColorPrimaryDark = Color(0xFF00574B)
    val ColorAccent = Color(0xFFD81B60)
    val UiAccent = Color(0xFF0077FF)

    val LightActionBar = Color(0xFFFFFFFF)
    val DarkActionBar = Color(0xFF202124)
    val BlackActionBar = Color(0xFF000000)

    val LightStatusBar = Color(0xFF000000)
    val DarkStatusBar = Color(0xFF202124)
    val BlackStatusBar = Color(0xFF000000)

    val LightCard = Color(0xFFFFFFFF)
    val DarkCard = Color(0xFF424242)
    val BlackCard = Color(0xFF121212)

    val LightBlue = Color(0xFF5997C4)
    val SkyBlue = Color(0xFF1CA1D4)
    val DeepBlue = Color(0xFF28649C)
    val LittleBlue = Color(0xFFE9F2FC)
    val Green = Color(0xFF4CB648)
    val Red = Color(0xFFEE0000)
    val LightBlack = Color(0xFF303030)
    val Grey = Color(0xFFB4CAE9)
}

private val LightColorScheme = lightColorScheme(
    primary = OriginalPalette.ColorPrimary,
    onPrimary = Color(0xFFFFFFFF),
    primaryContainer = OriginalPalette.LittleBlue,
    onPrimaryContainer = OriginalPalette.ColorPrimaryDark,
    secondary = OriginalPalette.UiAccent,
    onSecondary = Color(0xFFFFFFFF),
    secondaryContainer = Color(0xFFDCEBFF),
    onSecondaryContainer = OriginalPalette.DeepBlue,
    tertiary = OriginalPalette.ColorAccent,
    onTertiary = Color(0xFFFFFFFF),
    tertiaryContainer = Color(0xFFFFDCE8),
    onTertiaryContainer = Color(0xFF5C0025),
    background = Color(0xFFF2F4F7),
    onBackground = Color(0xFF1A1C1E),
    surface = OriginalPalette.LightActionBar,
    onSurface = Color(0xFF1A1C1E),
    surfaceVariant = OriginalPalette.LightCard,
    onSurfaceVariant = Color(0xFF5F6368),
    outline = Color(0xFFD6DBE0),
    outlineVariant = Color(0xFFE6EAF0),
    error = OriginalPalette.Red,
    onError = Color(0xFFFFFFFF),
    errorContainer = Color(0xFFFFDAD6),
    onErrorContainer = Color(0xFF690005)
)

private val DarkColorScheme = darkColorScheme(
    primary = OriginalPalette.UiAccent,
    onPrimary = Color(0xFFFFFFFF),
    primaryContainer = Color(0xFF173A66),
    onPrimaryContainer = OriginalPalette.LittleBlue,
    secondary = OriginalPalette.ColorPrimary,
    onSecondary = Color(0xFFFFFFFF),
    secondaryContainer = Color(0xFF004D45),
    onSecondaryContainer = Color(0xFFC2F0E9),
    tertiary = OriginalPalette.ColorAccent,
    onTertiary = Color(0xFFFFFFFF),
    tertiaryContainer = Color(0xFF5B122E),
    onTertiaryContainer = Color(0xFFFFD9E5),
    background = OriginalPalette.LightBlack,
    onBackground = Color(0xFFECEFF1),
    surface = OriginalPalette.DarkActionBar,
    onSurface = Color(0xFFECEFF1),
    surfaceVariant = OriginalPalette.DarkCard,
    onSurfaceVariant = Color(0xFFBDC1C6),
    outline = Color(0xFF55595E),
    outlineVariant = Color(0xFF3C4043),
    error = Color(0xFFFF5E5E),
    onError = Color(0xFF450000),
    errorContainer = Color(0xFF7F1D1D),
    onErrorContainer = Color(0xFFFFDAD6)
)

private val BlackColorScheme = darkColorScheme(
    primary = OriginalPalette.UiAccent,
    onPrimary = Color(0xFFFFFFFF),
    primaryContainer = Color(0xFF0B2A52),
    onPrimaryContainer = OriginalPalette.LittleBlue,
    secondary = OriginalPalette.ColorPrimary,
    onSecondary = Color(0xFFFFFFFF),
    secondaryContainer = Color(0xFF003B34),
    onSecondaryContainer = Color(0xFFC2F0E9),
    tertiary = OriginalPalette.ColorAccent,
    onTertiary = Color(0xFFFFFFFF),
    tertiaryContainer = Color(0xFF4C0823),
    onTertiaryContainer = Color(0xFFFFD9E5),
    background = Color(0xFF000000),
    onBackground = Color(0xFFF5F5F5),
    surface = OriginalPalette.BlackActionBar,
    onSurface = Color(0xFFF5F5F5),
    surfaceVariant = OriginalPalette.BlackCard,
    onSurfaceVariant = Color(0xFFAAB2BA),
    outline = Color(0xFF282C30),
    outlineVariant = Color(0xFF1A1D20),
    error = Color(0xFFFF5E5E),
    onError = Color(0xFF450000),
    errorContainer = Color(0xFF5C0A0A),
    onErrorContainer = Color(0xFFFFDAD6)
)

object ToolPalette {
    val TealCard = OriginalPalette.ColorPrimary
    val IndigoCard = OriginalPalette.DeepBlue
    val AmberCard = Color(0xFFD97706)
    val RoseCard = OriginalPalette.ColorAccent
    val SkyCard = OriginalPalette.SkyBlue
    val EmeraldCard = OriginalPalette.Green
    val VioletCard = Color(0xFF6B46C1)
    val SlateCard = OriginalPalette.LightBlack
    val OrangeCard = Color(0xFFEA580C)
    val CyanCard = OriginalPalette.LightBlue
}

val AppTypography = Typography(
    displaySmall = TextStyle(
        fontFamily = SpaceGroteskFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 26.sp,
        lineHeight = 32.sp
    ),
    headlineMedium = TextStyle(
        fontFamily = SpaceGroteskFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 20.sp,
        lineHeight = 26.sp
    ),
    headlineSmall = TextStyle(
        fontFamily = SpaceGroteskFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 18.sp,
        lineHeight = 24.sp
    ),
    titleLarge = TextStyle(
        fontFamily = SpaceGroteskFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 17.sp,
        lineHeight = 22.sp
    ),
    titleMedium = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 15.sp,
        lineHeight = 20.sp
    ),
    titleSmall = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 13.sp,
        lineHeight = 18.sp
    ),
    bodyLarge = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 14.sp,
        lineHeight = 20.sp
    ),
    bodyMedium = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 13.sp,
        lineHeight = 18.sp
    ),
    bodySmall = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 12.sp,
        lineHeight = 16.sp
    ),
    labelLarge = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 13.sp,
        lineHeight = 18.sp
    ),
    labelMedium = TextStyle(
        fontFamily = PlusJakartaSansFamily,
        fontWeight = FontWeight.Medium,
        fontSize = 11.sp,
        lineHeight = 14.sp
    ),
    labelSmall = TextStyle(
        fontFamily = JetBrainsMonoFamily,
        fontWeight = FontWeight.Medium,
        fontSize = 10.sp,
        lineHeight = 14.sp
    )
)

val AppShapes = Shapes(
    small = RoundedCornerShape(6.dp),
    medium = RoundedCornerShape(10.dp),
    large = RoundedCornerShape(14.dp),
    extraLarge = RoundedCornerShape(18.dp)
)

enum class ThemeMode(val label: String) {
    LIGHT("Light"),
    DARK("Dark"),
    BLACK("Black (AMOLED)")
}

@Composable
fun ApkEditorTheme(
    themeMode: ThemeMode = ThemeMode.DARK,
    content: @Composable () -> Unit
) {
    val colorScheme = when (themeMode) {
        ThemeMode.LIGHT -> LightColorScheme
        ThemeMode.DARK -> DarkColorScheme
        ThemeMode.BLACK -> BlackColorScheme
    }

    val statusBarColor = when (themeMode) {
        ThemeMode.LIGHT -> OriginalPalette.LightStatusBar
        ThemeMode.DARK -> OriginalPalette.DarkStatusBar
        ThemeMode.BLACK -> OriginalPalette.BlackStatusBar
    }

    val navBarColor = statusBarColor

    val view = LocalView.current
    if (!view.isInEditMode) {
        SideEffect {
            val window = (view.context as? Activity)?.window ?: return@SideEffect
            @Suppress("DEPRECATION")
            window.statusBarColor = statusBarColor.toArgb()
            @Suppress("DEPRECATION")
            window.navigationBarColor = navBarColor.toArgb()
            val controller = WindowCompat.getInsetsController(window, view)
            controller.isAppearanceLightStatusBars = false
            controller.isAppearanceLightNavigationBars = false
        }
    }

    MaterialTheme(
        colorScheme = colorScheme,
        typography = AppTypography,
        shapes = AppShapes,
        content = content
    )
}
