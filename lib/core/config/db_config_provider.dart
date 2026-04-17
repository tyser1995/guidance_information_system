import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─── Keys ─────────────────────────────────────────────────────────────────────

const _kUseRemote = 'gis_use_remote_db';
const _kSupabaseUrl = 'gis_supabase_url';
const _kSupabaseAnonKey = 'gis_supabase_anon_key';

// ─── Model ────────────────────────────────────────────────────────────────────

class DbConfig {
  final bool useRemote;
  final String supabaseUrl;
  final String supabaseAnonKey;

  const DbConfig({
    this.useRemote = false,
    this.supabaseUrl = '',
    this.supabaseAnonKey = '',
  });

  bool get hasValidCredentials =>
      supabaseUrl.trim().isNotEmpty && supabaseAnonKey.trim().isNotEmpty;

  DbConfig copyWith({
    bool? useRemote,
    String? supabaseUrl,
    String? supabaseAnonKey,
  }) =>
      DbConfig(
        useRemote: useRemote ?? this.useRemote,
        supabaseUrl: supabaseUrl ?? this.supabaseUrl,
        supabaseAnonKey: supabaseAnonKey ?? this.supabaseAnonKey,
      );
}

// ─── Notifier ─────────────────────────────────────────────────────────────────

class DbConfigNotifier extends AsyncNotifier<DbConfig> {
  @override
  Future<DbConfig> build() async {
    final prefs = await SharedPreferences.getInstance();
    return DbConfig(
      useRemote: prefs.getBool(_kUseRemote) ?? false,
      supabaseUrl: prefs.getString(_kSupabaseUrl) ?? '',
      supabaseAnonKey: prefs.getString(_kSupabaseAnonKey) ?? '',
    );
  }

  Future<void> setCredentials({
    required String url,
    required String anonKey,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kSupabaseUrl, url.trim());
    await prefs.setString(_kSupabaseAnonKey, anonKey.trim());
    state = AsyncData(
      state.valueOrNull?.copyWith(supabaseUrl: url.trim(), supabaseAnonKey: anonKey.trim()) ??
          DbConfig(supabaseUrl: url.trim(), supabaseAnonKey: anonKey.trim()),
    );
  }

  Future<bool> setUseRemote(bool value) async {
    final cfg = state.valueOrNull ?? const DbConfig();
    if (value && !cfg.hasValidCredentials) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kUseRemote, value);
    state = AsyncData(cfg.copyWith(useRemote: value));
    return true;
  }

  Future<void> clearCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSupabaseUrl);
    await prefs.remove(_kSupabaseAnonKey);
    await prefs.setBool(_kUseRemote, false);
    state = const AsyncData(DbConfig());
  }
}

// ─── Providers ────────────────────────────────────────────────────────────────

final dbConfigProvider =
    AsyncNotifierProvider<DbConfigNotifier, DbConfig>(DbConfigNotifier.new);

/// Flat bool — true when Supabase remote is active.
final useRemoteDbProvider = Provider<bool>((ref) {
  return ref.watch(dbConfigProvider).valueOrNull?.useRemote ?? false;
});
