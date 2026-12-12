import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../domain/notice_filter.dart';

/// The centred icon, title and text used by the empty and error views.
class NoticeMessage extends StatelessWidget {
  const NoticeMessage._({
    required this.icon,
    required this.titleKey,
    required this.bodyKey,
    this.onRetry,
  });

  /// No notices at all from the school.
  const NoticeMessage.empty()
    : this._(
        icon: Icons.campaign,
        titleKey: LocaleKeys.empty_title,
        bodyKey: LocaleKeys.empty_body,
      );

  /// There are notices, but none match [filter].
  const NoticeMessage.emptyFilter(NoticeFilter filter)
    : this._(
        icon: filter == NoticeFilter.unread
            ? Icons.done_all
            : Icons.inbox_outlined,
        titleKey: filter == NoticeFilter.unread
            ? LocaleKeys.empty_unread_title
            : LocaleKeys.empty_category_title,
        bodyKey: filter == NoticeFilter.unread
            ? LocaleKeys.empty_unread_body
            : LocaleKeys.empty_category_body,
      );

  const NoticeMessage.error({required VoidCallback onRetry})
    : this._(
        icon: Icons.warning_amber_rounded,
        titleKey: LocaleKeys.error_title,
        bodyKey: LocaleKeys.error_body,
        onRetry: onRetry,
      );

  final IconData icon;
  final String titleKey;
  final String bodyKey;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NoticeColors.of(context);
    final isError = onRetry != null;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Gap.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 44,
              backgroundColor: isError ? colors.errorTile : colors.iconTile,
              child: Icon(
                icon,
                size: 40,
                color: isError ? theme.colorScheme.error : colors.accentText,
              ),
            ),
            const SizedBox(height: Gap.lg),
            Text(
              context.tr(titleKey),
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Gap.xs),
            Text(
              context.tr(bodyKey),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: Gap.lg),
              FilledButton(
                onPressed: onRetry,
                child: Text(context.tr(LocaleKeys.action_retry)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
