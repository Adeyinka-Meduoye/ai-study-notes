import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';
import '../widgets/error_message.dart';

class ProfileSettingsScreen extends ConsumerWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileViewModelProvider);
    final authState = ref.watch(authViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Name: ${authState.userName ?? 'Guest'}'),
            Text('User: ${authState.userId ?? 'Guest (Sign-in coming soon)'}'),
            const SizedBox(height: 20),
            const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            SwitchListTile(
              title: const Text('Dark Theme'),
              value: profileState.isDarkTheme,
              onChanged: (value) =>
                  ref.read(profileViewModelProvider.notifier).toggleTheme(value),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: profileState.isLoading
                  ? null
                  : () => ref.read(profileViewModelProvider.notifier).clearData(),
              child: const Text('Clear All Data'),
            ),
            if (profileState.isLoading) const Center(child: CircularProgressIndicator()),
            if (profileState.error != null) ErrorMessage(message: profileState.error!),
          ],
        ),
      ),
    );
  }
}