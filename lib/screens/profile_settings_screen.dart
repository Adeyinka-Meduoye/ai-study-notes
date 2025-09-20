import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/navigation_provider.dart';
import '../providers/providers.dart';
import '../widgets/error_message.dart';

class ProfileSettingsScreen extends ConsumerWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileViewModelProvider);
    final authState = ref.watch(authViewModelProvider);

    return Scaffold(
            appBar: AppBar(
        title: const Text("Profile Settings"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profile',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                'Name: ${authState.userName ?? 'Guest'}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                'User ID: ${authState.userId ?? 'Guest'}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
      
              // ✅ If Guest → Show Sign In button
              if (authState.userId == null) ...[
                ElevatedButton(
                  onPressed: () {
                    ref.read(navigationProvider.notifier).setIndex(0); // Go to Sign In
                  },
                  child: const Text("Sign In"),
                ),
              ] else ...[
                ElevatedButton(
                  onPressed: () async {
                    await ref.read(authViewModelProvider.notifier).signOut();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                  child: const Text("Sign Out"),
                ),
              ],
      
              const SizedBox(height: 20),
              Text(
                'Settings',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              SwitchListTile(
                title: Text(
                  'Dark Theme',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                value: profileState.isDarkTheme,
                onChanged: (value) => ref
                    .read(profileViewModelProvider.notifier)
                    .toggleTheme(value),
                activeThumbColor: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: profileState.isLoading
                    ? null
                    : () => ref
                        .read(profileViewModelProvider.notifier)
                        .clearData(),
                child: Text(
                  'Clear All Data',
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: Colors.white),
                ),
              ),
              if (profileState.isLoading)
                const Center(child: CircularProgressIndicator()),
              if (profileState.error != null)
                ErrorMessage(message: profileState.error!),
            ],
          ),
        ),
      ),
    );
  }
}
