import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/validators.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/users_provider.dart';

class UsersScreen extends ConsumerWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSuperAdmin = ref.watch(isSuperAdminProvider);

    if (!isSuperAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('User Management')),
        body: const Center(
          child: Text('Access restricted to Super Admin'),
        ),
      );
    }

    final usersAsync = ref.watch(usersListProvider);
    final formState = ref.watch(usersNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: const Text('User Management'),
        actions: [
          FilledButton.icon(
            onPressed: () =>
                _showUserDialog(context, ref, isCreate: true),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add User'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primaryColor,
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: usersAsync.when(
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (users) => SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: DataTable(
              columns: const [
                DataColumn(label: Text('Username')),
                DataColumn(label: Text('Full Name')),
                DataColumn(label: Text('Role')),
                DataColumn(label: Text('College')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Last Login')),
                DataColumn(label: Text('Actions')),
              ],
              rows: users.map((user) => DataRow(cells: [
                    DataCell(Text(user.username,
                        style: const TextStyle(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.w600))),
                    DataCell(Text(user.fullName)),
                    DataCell(_RoleChip(user.role)),
                    DataCell(Text(user.college ?? '—')),
                    DataCell(Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          user.isActive
                              ? Icons.check_circle
                              : Icons.cancel,
                          size: 14,
                          color: user.isActive
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 4),
                        Text(user.isActive ? 'Active' : 'Inactive',
                            style: TextStyle(
                                fontSize: 12,
                                color: user.isActive
                                    ? Colors.green
                                    : Colors.red)),
                      ],
                    )),
                    DataCell(Text(
                        DateFormatter.formatDateTime(user.lastLogin),
                        style: const TextStyle(fontSize: 12))),
                    DataCell(Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, size: 18),
                          onPressed: () => _showUserDialog(
                              context, ref,
                              user: user),
                          tooltip: 'Edit',
                        ),
                        IconButton(
                          icon: const Icon(Icons.key, size: 18),
                          onPressed: () =>
                              _showChangePasswordDialog(context, ref, user),
                          tooltip: 'Change password',
                        ),
                        IconButton(
                          icon: Icon(
                            user.isActive
                                ? Icons.block
                                : Icons.check_circle_outline,
                            size: 18,
                            color: user.isActive
                                ? Colors.orange
                                : Colors.green,
                          ),
                          onPressed: () => ref
                              .read(usersNotifierProvider.notifier)
                              .toggleStatus(user.id, !user.isActive),
                          tooltip: user.isActive
                              ? 'Deactivate'
                              : 'Activate',
                        ),
                      ],
                    )),
                  ])).toList(),
            ),
          ),
        ),
      ),
    );
  }

  void _showUserDialog(BuildContext context, WidgetRef ref,
      {UserEntity? user, bool isCreate = false}) {
    showDialog(
      context: context,
      builder: (_) => _UserFormDialog(user: user, isCreate: isCreate),
    );
  }

  void _showChangePasswordDialog(
      BuildContext context, WidgetRef ref, UserEntity user) {
    showDialog(
      context: context,
      builder: (_) => _ChangePasswordDialog(userId: user.id),
    );
  }
}

class _RoleChip extends StatelessWidget {
  final String role;
  const _RoleChip(this.role);

  @override
  Widget build(BuildContext context) {
    final color = switch (role) {
      'super_admin' => Colors.purple,
      'counselor' => AppTheme.primaryColor,
      _ => Colors.teal,
    };
    return Chip(
      label: Text(RoleConstants.label(role),
          style: TextStyle(fontSize: 11, color: color)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color.withOpacity(0.3)),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
    );
  }
}

class _UserFormDialog extends ConsumerStatefulWidget {
  final UserEntity? user;
  final bool isCreate;
  const _UserFormDialog({this.user, required this.isCreate});

  @override
  ConsumerState<_UserFormDialog> createState() => _UserFormDialogState();
}

class _UserFormDialogState extends ConsumerState<_UserFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _fullNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _collegeCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _role = 'counselor';
  bool _isActive = true;

  @override
  void initState() {
    super.initState();
    final u = widget.user;
    if (u != null) {
      _usernameCtrl.text = u.username;
      _fullNameCtrl.text = u.fullName;
      _emailCtrl.text = u.email ?? '';
      _collegeCtrl.text = u.college ?? '';
      _role = u.role;
      _isActive = u.isActive;
    }
  }

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _collegeCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final notifier = ref.read(usersNotifierProvider.notifier);
    bool ok;
    if (widget.isCreate) {
      ok = await notifier.createUser(
        username: _usernameCtrl.text.trim(),
        password: _passwordCtrl.text,
        role: _role,
        fullName: _fullNameCtrl.text.trim(),
        email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        college: _collegeCtrl.text.trim().isEmpty
            ? null
            : _collegeCtrl.text.trim(),
      );
    } else {
      ok = await notifier.updateUser(
        id: widget.user!.id,
        fullName: _fullNameCtrl.text.trim(),
        role: _role,
        email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
        college: _collegeCtrl.text.trim().isEmpty
            ? null
            : _collegeCtrl.text.trim(),
        isActive: _isActive,
      );
    }
    if (ok && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(usersNotifierProvider);
    return AlertDialog(
      title: Text(widget.isCreate ? 'Add User' : 'Edit User'),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.isCreate)
                TextFormField(
                  controller: _usernameCtrl,
                  decoration: const InputDecoration(labelText: 'Username *'),
                  validator: (v) => Validators.minLength(v, 3, 'Username'),
                ),
              if (widget.isCreate) const SizedBox(height: 12),
              TextFormField(
                controller: _fullNameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name *'),
                validator: (v) => Validators.required(v, 'Full name'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _role,
                decoration: const InputDecoration(labelText: 'Role'),
                items: RoleConstants.all
                    .map((r) => DropdownMenuItem(
                        value: r, child: Text(RoleConstants.label(r))))
                    .toList(),
                onChanged: (v) => setState(() => _role = v!),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _collegeCtrl,
                decoration: const InputDecoration(labelText: 'College'),
              ),
              if (widget.isCreate) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _passwordCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password *'),
                  validator: Validators.password,
                ),
              ],
              if (!widget.isCreate) ...[
                const SizedBox(height: 8),
                SwitchListTile(
                  title: const Text('Active'),
                  value: _isActive,
                  onChanged: (v) => setState(() => _isActive = v),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
              if (state.error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(state.error!,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        ElevatedButton(
          onPressed: state.isLoading ? null : _submit,
          child: state.isLoading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2))
              : Text(widget.isCreate ? 'Create' : 'Update'),
        ),
      ],
    );
  }
}

class _ChangePasswordDialog extends ConsumerStatefulWidget {
  final String userId;
  const _ChangePasswordDialog({required this.userId});

  @override
  ConsumerState<_ChangePasswordDialog> createState() =>
      _ChangePasswordDialogState();
}

class _ChangePasswordDialogState
    extends ConsumerState<_ChangePasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(usersNotifierProvider);
    return AlertDialog(
      title: const Text('Change Password'),
      content: SizedBox(
        width: 320,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _passCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'New Password'),
                validator: Validators.password,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _confirmCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Confirm Password'),
                validator: (v) {
                  if (v != _passCtrl.text) return 'Passwords do not match';
                  return null;
                },
              ),
              if (state.error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(state.error!,
                      style: const TextStyle(color: Colors.red, fontSize: 12)),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        ElevatedButton(
          onPressed: state.isLoading
              ? null
              : () async {
                  if (!_formKey.currentState!.validate()) return;
                  final ok = await ref
                      .read(usersNotifierProvider.notifier)
                      .changePassword(widget.userId, _passCtrl.text);
                  if (ok && mounted) Navigator.pop(context);
                },
          child: const Text('Change'),
        ),
      ],
    );
  }
}
