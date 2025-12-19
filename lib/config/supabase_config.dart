import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase configuration class
/// 
/// To use this, you need to:
/// 1. Create a Supabase project at https://supabase.com
/// 2. Get your project URL and anon key from your project settings
/// 3. Replace the placeholder values below with your actual credentials
/// 
/// For security, consider using environment variables or a .env file
/// in production instead of hardcoding these values.
class SupabaseConfig {
  // TODO: Replace with your Supabase project URL
  static const String supabaseUrl = 'https://nespazxnzxdbfrzrvbqr.supabase.co';
  
  // TODO: Replace with your Supabase anon/public key
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5lc3BhenhuenhkYmZyenJ2YnFyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQxMDY1MDgsImV4cCI6MjA3OTY4MjUwOH0.9JnCn93RGzrVesyLB4veTpCoxyjixsWrg4v6b7VBEs0';

  /// Initialize Supabase with the configured credentials
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  /// Get the Supabase client instance
  static SupabaseClient get client => Supabase.instance.client;
}

