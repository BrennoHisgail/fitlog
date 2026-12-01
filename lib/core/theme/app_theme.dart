import 'package:flutter/material.dart';

/// Cores do FitLog (definidas no protótipo).
abstract final class AppCores {
  /// Laranja "Vivo profundo". Texto branco sobre ele só grande e em negrito.
  static const laranja = Color(0xFFF06000);

  /// Fundo suave para destaques (chips de ajuste, aba selecionada).
  static const laranjaSuave = Color(0xFFFFE3D1);

  /// Laranja escuro para TEXTO sobre fundo claro (contraste 5,5:1).
  static const laranjaTexto = Color(0xFFB34700);

  /// Fundo das telas: cinza quente.
  static const fundo = Color(0xFFF0EFED);
  static const card = Color(0xFFFFFFFF);
  static const cinzaClaro = Color(0xFFE7E5E2);
  static const borda = Color(0xFFD9D6D2);

  static const texto = Color(0xFF1C1917);
  static const textoSecundario = Color(0xFF6B6560);
  static const erro = Color(0xFFB42318);
  static const sucesso = Color(0xFF3F5212);
}

abstract final class AppTheme {
  static const _raio = 18.0;

  static ThemeData get claro {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppCores.laranja,
      onPrimary: Colors.white,
      primaryContainer: AppCores.laranjaSuave,
      onPrimaryContainer: AppCores.texto,
      secondary: AppCores.texto,
      onSecondary: Colors.white,
      surface: AppCores.fundo,
      onSurface: AppCores.texto,
      onSurfaceVariant: AppCores.textoSecundario,
      surfaceContainerLowest: AppCores.card,
      surfaceContainerLow: AppCores.card,
      surfaceContainer: AppCores.card,
      surfaceContainerHigh: AppCores.card,
      surfaceContainerHighest: AppCores.cinzaClaro,
      outline: AppCores.borda,
      outlineVariant: AppCores.cinzaClaro,
      error: AppCores.erro,
      onError: Colors.white,
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: 'Outfit',
      scaffoldBackgroundColor: AppCores.fundo,
    );

    final texto = base.textTheme.apply(
      bodyColor: AppCores.texto,
      displayColor: AppCores.texto,
    );

    final botaoForma = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(_raio),
    );
    const botaoTamanho = Size.fromHeight(56);
    const botaoTexto = TextStyle(
      fontFamily: 'Outfit',
      fontSize: 19, // grande e em negrito: branco legível sobre o laranja
      fontWeight: FontWeight.w800,
    );

    return base.copyWith(
      textTheme: texto.copyWith(
        headlineMedium: texto.headlineMedium?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        headlineSmall: texto.headlineSmall?.copyWith(
          fontWeight: FontWeight.w800,
        ),
        titleLarge: texto.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        titleMedium: texto.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppCores.fundo,
        foregroundColor: AppCores.texto,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'Outfit',
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: AppCores.texto,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppCores.card,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: botaoTamanho,
          shape: botaoForma,
          textStyle: botaoTexto,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: botaoTamanho,
          shape: botaoForma,
          backgroundColor: AppCores.card,
          foregroundColor: AppCores.texto,
          side: BorderSide.none,
          textStyle: botaoTexto.copyWith(
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppCores.laranjaTexto,
          minimumSize: const Size(48, 48),
          textStyle: const TextStyle(
            fontFamily: 'Outfit',
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppCores.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppCores.borda),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppCores.laranja, width: 2),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppCores.card,
        side: BorderSide.none,
        shape: const StadiumBorder(),
        labelStyle: const TextStyle(
          fontFamily: 'Outfit',
          fontWeight: FontWeight.w600,
          color: AppCores.texto,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppCores.card,
        surfaceTintColor: Colors.transparent,
        indicatorColor: AppCores.laranjaSuave,
        elevation: 0,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            fontFamily: 'Outfit',
            fontSize: 12,
            fontWeight: states.contains(WidgetState.selected)
                ? FontWeight.w700
                : FontWeight.w600,
            color: states.contains(WidgetState.selected)
                ? AppCores.texto
                : AppCores.textoSecundario,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppCores.texto
                : AppCores.textoSecundario,
          ),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppCores.texto,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppCores.card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppCores.laranja,
      ),
    );
  }
}
