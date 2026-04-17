import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/config/db_config_provider.dart';
import '../../../../core/theme/app_theme.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _urlCtrl = TextEditingController();
  final _keyCtrl = TextEditingController();
  bool _obscureKey = true;
  bool _saving = false;
  String? _feedback;
  bool _feedbackOk = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cfg = ref.read(dbConfigProvider).valueOrNull;
      if (cfg != null) {
        _urlCtrl.text = cfg.supabaseUrl;
        _keyCtrl.text = cfg.supabaseAnonKey;
      }
    });
  }

  @override
  void dispose() {
    _urlCtrl.dispose();
    _keyCtrl.dispose();
    super.dispose();
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────

  void _setFeedback(String msg, {bool ok = false}) {
    setState(() {
      _feedback = msg;
      _feedbackOk = ok;
    });
  }

  Future<void> _saveCredentials() async {
    final url = _urlCtrl.text.trim();
    final key = _keyCtrl.text.trim();
    if (url.isEmpty || key.isEmpty) {
      _setFeedback('Both URL and Anon Key are required.');
      return;
    }
    setState(() => _saving = true);
    try {
      // Validate by attempting a lightweight Supabase initialisation / re-init
      await Supabase.initialize(
        url: url,
        anonKey: key,
        debug: false,
      );
      await ref.read(dbConfigProvider.notifier).setCredentials(
            url: url,
            anonKey: key,
          );
      _setFeedback('Credentials saved successfully.', ok: true);
    } on Exception catch (e) {
      _setFeedback('Failed to validate credentials: $e');
    } finally {
      setState(() => _saving = false);
    }
  }

  Future<void> _toggleBackend(bool value) async {
    if (value) {
      await _saveCredentials();
      if (!_feedbackOk) return;
    }
    final ok =
        await ref.read(dbConfigProvider.notifier).setUseRemote(value);
    if (!ok) {
      _setFeedback('Save valid credentials first, then enable remote.');
      return;
    }
    _setFeedback(
      value ? 'Now using Supabase (remote).' : 'Now using local SQLite.',
      ok: true,
    );
  }

  Future<void> _disconnect() async {
    await ref.read(dbConfigProvider.notifier).clearCredentials();
    _urlCtrl.clear();
    _keyCtrl.clear();
    _setFeedback('Disconnected from Supabase.', ok: true);
  }

  // ─── Build ────────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final cfg = ref.watch(dbConfigProvider).valueOrNull ?? const DbConfig();

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Settings'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── Database backend card ────────────────────────────────────
                _SectionCard(
                  title: 'Database Backend',
                  icon: Icons.storage_outlined,
                  children: [
                    _StatusRow(useRemote: cfg.useRemote),
                    const SizedBox(height: 16),
                    SwitchListTile.adaptive(
                      title: const Text('Use Supabase (Remote)'),
                      subtitle: Text(
                        cfg.useRemote
                            ? 'Connected to Supabase'
                            : 'Using local SQLite / IndexedDB',
                        style: TextStyle(
                          color: cfg.useRemote ? Colors.green : Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      value: cfg.useRemote,
                      activeColor: AppTheme.primaryColor,
                      onChanged: _toggleBackend,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // ── Supabase credentials card ────────────────────────────────
                _SectionCard(
                  title: 'Supabase Credentials',
                  icon: Icons.cloud_outlined,
                  children: [
                    TextField(
                      controller: _urlCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Supabase Project URL',
                        hintText: 'https://xyzcompany.supabase.co',
                        prefixIcon: Icon(Icons.link),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _keyCtrl,
                      obscureText: _obscureKey,
                      decoration: InputDecoration(
                        labelText: 'Anon / Public Key',
                        hintText: 'eyJh...',
                        prefixIcon: const Icon(Icons.vpn_key_outlined),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscureKey
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                          onPressed: () =>
                              setState(() => _obscureKey = !_obscureKey),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _saving ? null : _saveCredentials,
                            icon: _saving
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2, color: Colors.white),
                                  )
                                : const Icon(Icons.save_outlined),
                            label: const Text('Save & Validate'),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                        if (cfg.hasValidCredentials) ...[
                          const SizedBox(width: 12),
                          OutlinedButton.icon(
                            onPressed: _disconnect,
                            icon: const Icon(Icons.link_off),
                            label: const Text('Disconnect'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.red,
                              side: const BorderSide(color: Colors.red),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (_feedback != null) ...[
                      const SizedBox(height: 12),
                      _FeedbackBanner(
                          message: _feedback!, isSuccess: _feedbackOk),
                    ],
                  ],
                ),
                const SizedBox(height: 20),

                // ── Supabase SQL schema ──────────────────────────────────────
                _SectionCard(
                  title: 'Supabase SQL Schema',
                  icon: Icons.code_outlined,
                  children: [
                    const Text(
                      'Run this in your Supabase SQL Editor to create the required tables:',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E2E),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: SelectableText(
                              _sqlSchema,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                color: Colors.greenAccent,
                                fontSize: 11,
                                height: 1.5,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            right: 8,
                            child: IconButton(
                              icon: const Icon(Icons.copy,
                                  color: Colors.white54, size: 18),
                              tooltip: 'Copy SQL',
                              onPressed: () {
                                Clipboard.setData(
                                    const ClipboardData(text: _sqlSchema));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('SQL copied to clipboard')),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Sub-widgets ──────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final bool useRemote;
  const _StatusRow({required this.useRemote});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: useRemote
            ? Colors.green.withOpacity(0.08)
            : Colors.blue.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            useRemote ? Icons.cloud_done_outlined : Icons.storage,
            color: useRemote ? Colors.green : AppTheme.primaryColor,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            useRemote ? 'Active: Supabase (Remote)' : 'Active: Local SQLite',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: useRemote ? Colors.green : AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  final String message;
  final bool isSuccess;
  const _FeedbackBanner({required this.message, required this.isSuccess});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isSuccess
            ? Colors.green.withOpacity(0.1)
            : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSuccess
              ? Colors.green.withOpacity(0.4)
              : Colors.red.withOpacity(0.4),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isSuccess ? Icons.check_circle_outline : Icons.error_outline,
            color: isSuccess ? Colors.green : Colors.red,
            size: 16,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: isSuccess ? Colors.green.shade800 : Colors.red.shade800,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── SQL Schema ───────────────────────────────────────────────────────────────

const _sqlSchema = '''
-- GIS Supabase Schema
-- Run in Supabase SQL Editor

create table if not exists users (
  id text primary key,
  username text unique not null,
  password_hash text not null,
  salt text not null default \'\',
  role text not null,
  full_name text not null,
  email text,
  college text,
  is_active boolean default true,
  last_login timestamptz,
  login_attempts integer default 0,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists students (
  id text primary key,
  student_id text unique not null,
  first_name text not null,
  middle_name text,
  last_name text not null,
  suffix text,
  gender text not null,
  birth_date date,
  birth_place text,
  address text,
  phone text,
  email text,
  religion text,
  nationality text default \'Filipino\',
  college text not null,
  course text not null,
  year_level text not null,
  student_type text not null,
  status text default \'active\',
  father_name text,
  father_occupation text,
  mother_name text,
  mother_occupation text,
  parent_address text,
  parent_phone text,
  emergency_contact text,
  emergency_relation text,
  emergency_phone text,
  has_cumulative_record boolean default false,
  has_psych_test boolean default false,
  counselor_id text,
  remarks text,
  enrolled_at timestamptz,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists psychological_tests (
  id text primary key,
  student_id text not null references students(id) on delete cascade,
  test_type text not null,
  school_year text not null,
  semester text not null,
  status text default \'pending\',
  test_date date,
  interpreted_at timestamptz,
  raw_scores text,
  anxiety_level text,
  depression_level text,
  stress_level text,
  self_esteem_level text,
  total_score real,
  overall_interpretation text,
  cas_scale text,
  needs_counseling boolean default false,
  administered_by text,
  interpreted_by text,
  remarks text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists counseling_sessions (
  id text primary key,
  student_id text not null references students(id) on delete cascade,
  counselor_id text not null,
  session_type text not null,
  concern text not null,
  session_date text not null,
  start_time text,
  end_time text,
  status text default \'scheduled\',
  notes text,
  interventions text,
  recommendations text,
  requires_follow_up boolean default false,
  follow_up_date text,
  session_number integer default 1,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- RLS: disable for internal app (enable + policies for production)
alter table users disable row level security;
alter table students disable row level security;
alter table psychological_tests disable row level security;
alter table counseling_sessions disable row level security;
''';
