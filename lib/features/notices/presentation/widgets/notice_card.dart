import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../domain/notice.dart';
import '../notice_labels.dart';

/// One notice. Expands in place when [isOpen].
///
/// Unread shows in four ways besides colour: the "New" label, a side bar, a
/// filled icon and a bold title.
class NoticeCard extends StatefulWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.serverTime,
    required this.isOpen,
    required this.onTap,
    required this.onSwipe,
    required this.onOpenLink,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool isOpen;
  final VoidCallback onTap;

  /// Flips read and unread.
  final VoidCallback onSwipe;
  final ValueChanged<Uri> onOpenLink;

  @override
  State<NoticeCard> createState() => _NoticeCardState();
}

class _NoticeCardState extends State<NoticeCard>
    with SingleTickerProviderStateMixin {
  late final _expansion = AnimationController(
    vsync: this,
    duration: Motion.expand,
    value: widget.isOpen ? 1 : 0,
  );
  late final _height = _expansion.drive(CurveTween(curve: Curves.easeOutCubic));

  @override
  void didUpdateWidget(NoticeCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpen == oldWidget.isOpen) return;
    widget.isOpen ? _expansion.forward() : _expansion.reverse();
  }

  @override
  void dispose() {
    _expansion.dispose();
    super.dispose();
  }

  /// A quick double tap would open the card and close it again. Taps are
  /// ignored until the card has finished moving.
  void _handleTap() {
    if (!_expansion.isAnimating) widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notice = widget.notice;
    final swipeLabel = context.tr(
      notice.isRead
          ? LocaleKeys.notices_mark_unread
          : LocaleKeys.notices_mark_read,
    );

    return Dismissible(
      key: ValueKey(notice.id),
      // The card never leaves the list. It springs back with its new state.
      confirmDismiss: (_) async {
        widget.onSwipe();
        return false;
      },
      background: _SwipeHint(
        label: swipeLabel,
        isRead: notice.isRead,
        alignment: AlignmentDirectional.centerStart,
      ),
      secondaryBackground: _SwipeHint(
        label: swipeLabel,
        isRead: notice.isRead,
        alignment: AlignmentDirectional.centerEnd,
      ),
      child: Semantics(
        expanded: widget.isOpen,
        // Screen reader users cannot swipe, so they get the same action here.
        customSemanticsActions: {
          CustomSemanticsAction(label: swipeLabel): widget.onSwipe,
        },
        child: Material(
          color: theme.colorScheme.surfaceContainer,
          shape: RoundedRectangleBorder(
            borderRadius: Corner.card,
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _handleTap,
            child: Stack(
              children: [
                if (!notice.isRead)
                  PositionedDirectional(
                    start: 0,
                    top: 0,
                    bottom: 0,
                    width: Gap.xs,
                    child: ColoredBox(color: theme.colorScheme.primary),
                  ),
                Padding(
                  padding: const EdgeInsets.all(Gap.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(
                        notice: notice,
                        serverTime: widget.serverTime,
                        // Being read right now, so not faded yet.
                        isFaded: notice.isRead && !widget.isOpen,
                      ),
                      _Body(notice: notice, height: _height),
                      if (notice.link case final link?)
                        _AttachmentChip(
                          onPressed: () => widget.onOpenLink(link),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.notice,
    required this.serverTime,
    required this.isFaded,
  });

  final Notice notice;
  final DateTime serverTime;
  final bool isFaded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = NoticeColors.of(context);
    final language = context.locale.languageCode;
    final time = noticeTimeLabel(
      notice.publishedAt,
      now: serverTime,
      languageCode: language,
    );

    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isFaded ? colors.readIconTile : colors.iconTile,
            borderRadius: Corner.tile,
          ),
          child: Icon(
            notice.category.icon(isRead: notice.isRead),
            color: isFaded ? colors.readText : colors.accentText,
          ),
        ),
        const SizedBox(width: Gap.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notice.titleFor(language),
                style: notice.isRead
                    ? theme.textTheme.titleMedium?.copyWith(
                        color: isFaded ? colors.readText : null,
                        fontWeight: FontWeight.w400,
                      )
                    : theme.textTheme.titleMedium,
              ),
              Text(
                '$time · ${notice.category.label}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isFaded
                      ? colors.readText
                      : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (!notice.isRead) ...[
          const SizedBox(width: Gap.sm),
          Text(
            context.tr(LocaleKeys.notices_new),
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.accentText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ],
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.notice, required this.height});

  final Notice notice;
  final Animation<double> height;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: height,
    // Closed means gone, so screen readers do not read hidden text.
    builder: (context, child) => height.value == 0
        ? const SizedBox(width: double.infinity)
        : SizeTransition(
            sizeFactor: height,
            alignment: AlignmentDirectional.topStart,
            child: child,
          ),
    child: Padding(
      padding: const EdgeInsets.only(top: Gap.md),
      child: Text(
        notice.bodyFor(context.locale.languageCode),
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    ),
  );
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: Gap.xs),
      child: ActionChip(
        avatar: Icon(
          Icons.attach_file,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        label: Text(context.tr(LocaleKeys.notices_open_attachment)),
        labelStyle: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
        onPressed: onPressed,
      ),
    );
  }
}

class _SwipeHint extends StatelessWidget {
  const _SwipeHint({
    required this.label,
    required this.isRead,
    required this.alignment,
  });

  final String label;
  final bool isRead;
  final AlignmentDirectional alignment;

  @override
  Widget build(BuildContext context) {
    final colors = NoticeColors.of(context);
    return ExcludeSemantics(
      child: Container(
        alignment: alignment,
        padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
        decoration: BoxDecoration(
          color: colors.iconTile,
          borderRadius: Corner.card,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isRead ? Icons.mark_email_unread : Icons.drafts,
              color: colors.accentText,
            ),
            const SizedBox(width: Gap.sm),
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: colors.accentText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
