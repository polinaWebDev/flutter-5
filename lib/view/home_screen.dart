import 'package:flutter/material.dart';

import '../model/user_profile.dart';
import '../viewmodel/app_view_model.dart';
import 'profile_edit_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppViewModel viewModel;

  const HomeScreen({super.key, required this.viewModel});

  void _openEdit(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => ProfileEditScreen(viewModel: viewModel)));
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Выход'),
        content: const Text('Выйти из аккаунта?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Отмена')),
          TextButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Выйти')),
        ],
      ),
    );

    if (ok == true) viewModel.logout();
  }

  @override
  Widget build(BuildContext context) {
    final profile = viewModel.profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль'),
        actions: [
          IconButton(
            onPressed: () => _confirmLogout(context),
            icon: const Icon(Icons.logout),
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: SafeArea(child: _ProfileView(profile: profile)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openEdit(context),
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Редактировать'),
      ),
    );
  }
}

class _ProfileView extends StatelessWidget {
  final UserProfile profile;

  const _ProfileView({required this.profile});

  @override
  Widget build(BuildContext context) {
    final hasName = profile.name.isNotEmpty;

    final rows = <Widget>[
      if (hasName) _InfoTile(icon: Icons.person_outline, label: 'Имя', value: profile.name),
      _InfoTile(icon: Icons.email_outlined, label: 'Email', value: profile.email),
      if (profile.phone.isNotEmpty)
        _InfoTile(icon: Icons.phone_outlined, label: 'Телефон', value: profile.phone),
      if (profile.city.isNotEmpty)
        _InfoTile(icon: Icons.location_city_outlined, label: 'Город', value: profile.city),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: CircleAvatar(
              radius: 44,
              backgroundColor: Colors.purple.shade100,
              child: Text(
                _initials(profile.name),
                style: const TextStyle(fontSize: 32, color: Colors.purple),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              hasName ? profile.name : 'Имя не указано',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: hasName ? null : Theme.of(context).hintColor,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 0,
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            child: Column(children: rows),
          ),
        ],
      ),
    );
  }

  String _initials(String name) => name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label, style: Theme.of(context).textTheme.bodySmall),
      subtitle: Text(value, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
