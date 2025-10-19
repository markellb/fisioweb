import 'dart:io';
import 'package:flutter/foundation.dart';

/// Utility class for detecting the current platform
class PlatformDetector {
  /// Detecta si la aplicación está ejecutándose en Android
  static bool isAndroid() {
    return !kIsWeb && Platform.isAndroid;
  }

  /// Detecta si la aplicación está ejecutándose en Web
  static bool isWeb() {
    return kIsWeb;
  }

  /// Detecta si la aplicación está ejecutándose en iOS
  static bool isIOS() {
    return !kIsWeb && Platform.isIOS;
  }

  /// Detecta si la aplicación está ejecutándose en un dispositivo móvil
  static bool isMobile() {
    return !kIsWeb && (Platform.isAndroid || Platform.isIOS);
  }

  /// Detecta si la aplicación está ejecutándose en desktop
  static bool isDesktop() {
    return !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);
  }

  /// Obtiene el nombre de la plataforma actual
  static String getPlatformName() {
    if (kIsWeb) return 'Web';
    if (Platform.isAndroid) return 'Android';
    if (Platform.isIOS) return 'iOS';
    if (Platform.isWindows) return 'Windows';
    if (Platform.isMacOS) return 'macOS';
    if (Platform.isLinux) return 'Linux';
    return 'Unknown';
  }
} 