import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Sistema de diseño de AgroField — dark-first, identidad "verde agrícola
/// cálido". No es un dark mode genérico de Material invertido: el fondo
/// tiene un matiz oliva oscuro (no negro puro), y el acento cálido
/// (terracota/cosecha) se reserva para lo que realmente importa resaltar
/// (utilidad positiva, acciones primarias), nunca decorativo.
///
/// Firma visual de la app: el "anillo de cosecha" (ver
/// `shared/widgets/anillo_cosecha.dart`) — un progreso radial que muestra
/// cajas vendidas/merma vs. cosechadas, presente en tarjetas de lote y
/// resumen de invernadero. Encarna el propósito de la app (seguimiento de
/// cosecha) en vez de ser una barra de progreso genérica.
class AppColors {
  AppColors._();

  // Fondo — oliva oscuro, no negro puro
  static const background = Color(0xFF12140F);
  static const surface = Color(0xFF1B1F16);
  static const surfaceElevada = Color(0xFF232A1C);
  static const borde = Color(0xFF2B3324);

  // Texto
  static const textoPrimario = Color(0xFFF1F3EC);
  static const textoSecundario = Color(0xFFA9B2A0);
  static const textoDeshabilitado = Color(0xFF6B7263);

  // Marca — verde hoja
  static const primario = Color(0xFF7CB668);
  static const primarioOscuro = Color(0xFF3E5C34);
  static const primarioContenedor = Color(0xFF2A3821);

  // Acento — terracota/cosecha (uso deliberado, no decorativo)
  static const acento = Color(0xFFD98E4A);
  static const acentoContenedor = Color(0xFF3D2E1C);

  // Semánticos
  static const exito = Color(0xFF6FBF73);
  static const advertencia = Color(0xFFE0B34D);
  static const error = Color(0xFFE0605A);
  static const info = Color(0xFF6FA8C9); // frío, deliberado: contraste con la paleta cálida para lo puramente informativo

  // Estado de sincronización (usado en SyncStatusBadge)
  static const pendienteSync = advertencia;
  static const sincronizado = textoSecundario;
  static const errorSync = error;
}

class AppSpacing {
  AppSpacing._();
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

class AppRadius {
  AppRadius._();
  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
}

class AppTypography {
  AppTypography._();

  /// Display: Fraunces — serif con carácter orgánico/cálido, usado con
  /// restricción (solo cifras grandes de rentabilidad y títulos de
  /// pantalla). Evoca el registro/libro de cosecha, no una app genérica.
  static TextTheme get _display => GoogleFonts.frauncesTextTheme();

  /// Body/UI: Manrope — sans geométrica, muy legible en pantallas
  /// pequeñas con datos densos (tablas de gastos, cantidades, montos).
  static TextTheme get _body => GoogleFonts.manropeTextTheme();

  static TextTheme textTheme(Color colorBase) {
    final base = _body.apply(
      bodyColor: colorBase,
      displayColor: colorBase,
    );
    final display = _display.apply(
      bodyColor: colorBase,
      displayColor: colorBase,
    );

    return base.copyWith(
      // Cifras grandes (totales de rentabilidad, "$1,240.50") en Fraunces.
      displayLarge: display.displayLarge?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 40,
        height: 1.1,
      ),
      displayMedium: display.displayMedium?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 30,
        height: 1.15,
      ),
      // Títulos de pantalla/sección en Fraunces, restringido a headline.
      headlineLarge: display.headlineLarge?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 26,
      ),
      headlineMedium: display.headlineMedium?.copyWith(
        fontWeight: FontWeight.w600,
        fontSize: 21,
      ),
      // Todo lo demás (UI, datos, formularios) en Manrope.
      titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w700),
      titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      bodyLarge: base.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      bodyMedium: base.bodyMedium?.copyWith(fontWeight: FontWeight.w400),
      labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
      labelSmall: base.labelSmall?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    );
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData get oscuro {
    final colorScheme = const ColorScheme.dark().copyWith(
      brightness: Brightness.dark,
      primary: AppColors.primario,
      onPrimary: AppColors.background,
      secondary: AppColors.acento,
      onSecondary: AppColors.background,
      surface: AppColors.surface,
      onSurface: AppColors.textoPrimario,
      error: AppColors.error,
      onError: AppColors.textoPrimario,
      outline: AppColors.borde,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: AppTypography.textTheme(AppColors.textoPrimario),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textoPrimario,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.textTheme(AppColors.textoPrimario)
            .headlineMedium,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
          side: const BorderSide(color: AppColors.borde, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primario,
          foregroundColor: AppColors.background,
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg, vertical: AppSpacing.md),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textoPrimario,
          side: const BorderSide(color: AppColors.borde),
          padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg, vertical: AppSpacing.md),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceElevada,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md, vertical: AppSpacing.md),
        hintStyle: const TextStyle(color: AppColors.textoDeshabilitado),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borde,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
