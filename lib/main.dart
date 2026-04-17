import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/utils/app_logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load .env (non-fatal — may not exist in production builds)
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {}

  // Attempt to initialise Supabase from saved SharedPreferences.
  // Falls back silently — the app always works with local SQLite.
  await _tryInitSupabase();

  runApp(const ProviderScope(child: GuidanceApp()));
}

Future<void> _tryInitSupabase() async {
  try {
    final prefs = await SharedPreferences.getInstance();

    // Prefer saved credentials; fall back to .env defaults
    final url = prefs.getString('gis_supabase_url')?.trim().isNotEmpty == true
        ? prefs.getString('gis_supabase_url')!.trim()
        : dotenv.maybeGet('SUPABASE_URL') ?? '';

    final anonKey =
        prefs.getString('gis_supabase_anon_key')?.trim().isNotEmpty == true
            ? prefs.getString('gis_supabase_anon_key')!.trim()
            : dotenv.maybeGet('SUPABASE_ANON_KEY') ?? '';

    if (url.isNotEmpty && anonKey.isNotEmpty) {
      await Supabase.initialize(
        url: url,
        anonKey: anonKey,
        debug: false,
      );
      AppLogger.info('Supabase initialised from saved credentials.');
    }
  } catch (e) {
    AppLogger.warning('Supabase init skipped: $e');
  }
}
