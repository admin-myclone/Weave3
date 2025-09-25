import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pretty_logger/pretty_logger.dart';
import 'package:weave3/admin/portal/widgets/content_manager.dart';
import 'package:weave3/admin/portal/widgets/sense_provider.dart';
import 'package:weave3/admin/portal/widgets/toggle_item.dart';

class SenseListItem extends ConsumerWidget {
  const SenseListItem({
    super.key,
    required this.sensePath,
    required this.onTap,
    required this.selectionProvider,
  });

  final String sensePath;
  final VoidCallback onTap;
  final StateProvider<String?> selectionProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSelected = ref.watch(
      selectionProvider.select((currentPath) => currentPath == sensePath),
    );
    final asyncSense = ref.watch(senseProvider(sensePath));
    return asyncSense.when(
      data: (sense) {
        final theme = Theme.of(context);
        final content = sense != null
            ? ContentManager.instance
                .getDataWidgets(sense, disableOverlay: true)[0]
            : Center(
                child: Icon(
                  Icons.question_mark,
                  color: theme.colorScheme.error,
                ),
              );
        return ToggleItem(
          isOn: isSelected,
          onToggle: (isOn) => onTap(),
          child: content,
        );
      },
      loading: () => ToggleItem(
        isOn: isSelected,
        onToggle: (isOn) => onTap(),
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stackTrace) {
        log.severe(
            'Error loading sense: $sensePath\nError: $error\nStackTrace: $stackTrace');
        return ToggleItem(
          isOn: isSelected,
          onToggle: (isOn) => onTap(),
          child: ErrorWidget(error),
        );
      },
    );
  }
}
