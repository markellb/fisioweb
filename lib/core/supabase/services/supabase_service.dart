import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


// Inicializar Supabase
Future<void> initSupabase() async {
  await Supabase.initialize(
    url: 'https://knxaexfwjhxxllfygsgs.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtueGFleGZ3amh4eGxsZnlnc2dzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDg3OTUwMjgsImV4cCI6MjA2NDM3MTAyOH0.IF9OxGw_oL_hJ8ED2G4P6vyLcbGCe5GOYD1Tvjnc-4U'
    );
}

Future<bool> signInWithEmail(String email, String password) async {
  final supabase = Supabase.instance.client;

  try {
    final response = await supabase.auth.signInWithPassword(email: email, password: password);

    if (response.user != null) {
      print("✅ Inicio de sesión exitoso: ${response.user!.email}");
      return true;
    } else {
      print("❌ No se pudo iniciar sesión.");
      return false;
    }
  } catch (e) {
    print("⚠️ Error al iniciar sesión: $e");
    return false;
  }
}

Future<bool> signOut() async {
  final supabase = Supabase.instance.client;

  try {
    await supabase.auth.signOut();
    print("✅ Cierre de sesión exitoso.");
    return true;
  } catch (e) {
    print("⚠️ Error al cerrar sesión: $e");
    return false;
  }
}

// Proveedor de Supabase para usarlo con Riverpod
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});
