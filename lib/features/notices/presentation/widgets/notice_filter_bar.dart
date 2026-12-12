import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../domain/notice_filter.dart';
import '../notice_labels.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    context.locale; // Rebuild the labels when the language changes.
    final theme = Theme.of(context);
    return Wrap(
      spacing: Gap.sm,
      children: [
        for (final filter in NoticeFilter.values)
          ChoiceChip(
            label: Text(filter.label),
            labelStyle: theme.textTheme.labelLarge?.copyWith(
              color: filter == selected
                  ? theme.colorScheme.onPrimary
                  : theme.colorScheme.onSurfaceVariant,
            ),
            selected: filter == selected,
            onSelected: (_) => onSelected(filter),
          ),
      ],
    );
  }
}
