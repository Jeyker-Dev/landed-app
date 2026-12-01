import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import 'profile_provider.dart';

/// Displays the user's inbound forwarding address with copy and retry controls.
class ForwardingAddressCard extends ConsumerWidget {
  const ForwardingAddressCard({super.key});

  Future<void> _copyAddress(BuildContext context, String address) async {
    await Clipboard.setData(ClipboardData(text: address));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Address copied')));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final profileAsync = ref.watch(userProfileProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Your forwarding address', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            profileAsync.when(
              skipLoadingOnRefresh: false,
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
              error: (_, _) => Row(
                children: [
                  Expanded(
                    child: Text(
                      "Couldn't load your address",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  TextButton(
                    onPressed: () => ref.invalidate(userProfileProvider),
                    child: const Text('Retry'),
                  ),
                ],
              ),
              data: (profile) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: TowerColors.surfaceHigh,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: TowerColors.outline),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: SelectableText(
                            profile.inboundEmail,
                            style: TowerText.board.copyWith(
                              color: TowerColors.onSurface,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              _copyAddress(context, profile.inboundEmail),
                          icon: const Icon(Icons.copy_outlined),
                          color: TowerColors.primary,
                          tooltip: 'Copy address',
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Forward job application emails here and Landed will track them for you.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: TowerColors.onSurfaceMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
