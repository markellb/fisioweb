import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String supabaseUrl = 'https://knxaexfwjhxxllfygsgs.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtueGFleGZ3amh4eGxsZnlnc2dzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDg3OTUwMjgsImV4cCI6MjA2NDM3MTAyOH0.IF9OxGw_oL_hJ8ED2G4P6vyLcbGCe5GOYD1Tvjnc-4U';
  static const String redirectUrl = 'io.supabase.fisioapp://login-callback/';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
      debug: true,
    );
  }
} 