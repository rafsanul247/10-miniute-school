import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/locale_keys.g.dart';
import '../../../settings/presentation/settings_sheet.dart';
import '../../domain/notice.dart';
import '../../domain/notice_board.dart';
import '../controllers/notice_board_controller.dart';
import '../controllers/notice_list_controller.dart';
import '../notice_labels.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_message.dart';
import '../widgets/notice_skeletons.dart';

class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  final _refreshKey = GlobalKey<RefreshIndicatorState>();

  NoticeBoardController get _controller =>
      ref.read(noticeBoardControllerProvider.notifier);

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(noticeBoardControllerProvider);
    // While loading, Riverpod still carries the previous value or error.
    // Dropping it here means a reload always shows skeletons.
    final board = state.isLoading ? null : state.value;

    return Scaffold(
      appBar: _NoticesAppBar(
        unreadCount: board?.unreadCount ?? 0,
        onMarkAllRead: board != null && board.notices.isNotEmpty
            ? _markAllRead
            : null,
        onOpenSettings: () =>
            showSettingsSheet(context, onReload: _controller.reload),
      ),
      body: switch (state) {
        _ when state.isLoading => const NoticeSkeletons(),
        AsyncValue(:final value?) => _buildBoard(value),
        _ => NoticeMessage.error(onRetry: _controller.reload),
      },
    );
  }

  Widget _buildBoard(NoticeBoard board) {
    final view = ref.watch(noticeListControllerProvider);
    final visible = view.visible(board.notices);

    return RefreshIndicator(
      key: _refreshKey,
      onRefresh: _refresh,
      child: CustomScrollView(
        // Lets a short or empty list be pulled too.
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (board.notices.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
              sliver: SliverToBoxAdapter(
                child: NoticeFilterBar(
                  selected: view.filter,
                  onSelected: ref
                      .read(noticeListControllerProvider.notifier)
                      .selectFilter,
                ),
              ),
            ),
          if (visible.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: board.notices.isEmpty
                  ? const NoticeMessage.empty()
                  : NoticeMessage.emptyFilter(view.filter),
            )
          else
            SliverSafeArea(
              top: false,
              minimum: const EdgeInsets.all(Gap.lg),
              sliver: SliverList.separated(
                itemCount: visible.length,
                separatorBuilder: (_, _) => const SizedBox(height: Gap.md),
                itemBuilder: (context, index) {
                  final notice = visible[index];
                  return NoticeCard(
                    key: ValueKey(notice.id),
                    notice: notice,
                    serverTime: board.confirmed.serverTime,
                    isOpen: notice.id == view.openId,
                    onTap: () => _open(notice),
                    onSwipe: () => _swipe(notice),
                    onOpenLink: _openLink,
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  void _open(Notice notice) {
    final opened = ref
        .read(noticeListControllerProvider.notifier)
        .toggle(notice.id);
    if (opened) _setRead(notice.id, isRead: true);
  }

  void _swipe(Notice notice) =>
      _setRead(notice.id, isRead: !notice.isRead, offerUndo: true);

  Future<void> _setRead(
    String id, {
    required bool isRead,
    bool offerUndo = false,
  }) async {
    final result = await _controller.setRead(id, isRead: isRead);
    if (!mounted) return;
    switch (result) {
      case SaveResult.failed:
        _showSnackBar(
          isRead
              ? LocaleKeys.snack_read_failed
              : LocaleKeys.snack_unread_failed,
          actionKey: LocaleKeys.action_retry,
          onAction: () => _setRead(id, isRead: isRead, offerUndo: offerUndo),
        );
      case SaveResult.saved when offerUndo:
        _showSnackBar(
          isRead
              ? LocaleKeys.snack_marked_read
              : LocaleKeys.snack_marked_unread,
          actionKey: LocaleKeys.action_undo,
          onAction: () => _setRead(id, isRead: !isRead),
        );
      case SaveResult.saved || SaveResult.ignored:
        break;
    }
  }

  Future<void> _markAllRead() async {
    final result = await _controller.markAllRead();
    if (!mounted || result != SaveResult.failed) return;
    _showSnackBar(
      LocaleKeys.snack_read_all_failed,
      actionKey: LocaleKeys.action_retry,
      onAction: _markAllRead,
    );
  }

  Future<void> _refresh() async {
    final refreshed = await _controller.refresh();
    if (!mounted || refreshed) return;
    _showSnackBar(
      LocaleKeys.snack_refresh_failed,
      actionKey: LocaleKeys.action_retry,
      onAction: () => _refreshKey.currentState?.show(),
    );
  }

  Future<void> _openLink(Uri link) async {
    var opened = false;
    try {
      opened = await launchUrl(link, mode: LaunchMode.externalApplication);
    } on Exception {
      // No app can open it. The snackbar below says so.
    }
    if (!mounted || opened) return;
    _showSnackBar(
      LocaleKeys.snack_link_failed,
      actionKey: LocaleKeys.action_retry,
      onAction: () => _openLink(link),
    );
  }

  void _showSnackBar(
    String messageKey, {
    required String actionKey,
    required VoidCallback onAction,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.tr(messageKey)),
          duration: Motion.snackBar,
          // Snackbars with an action stay forever by default.
          persist: false,
          action: SnackBarAction(
            label: context.tr(actionKey),
            onPressed: onAction,
          ),
        ),
      );
  }
}

class _NoticesAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _NoticesAppBar({
    required this.unreadCount,
    required this.onMarkAllRead,
    required this.onOpenSettings,
  });

  final int unreadCount;

  /// Null hides the button: there is no list to mark.
  final VoidCallback? onMarkAllRead;
  final VoidCallback onOpenSettings;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final count = localNumber(unreadCount, context.locale.languageCode);
    // Title, badge and button share one fixed-height line, so their text stops
    // growing at 120%. Everything in the list scales without a limit.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: AppBar(
        title: Row(
          children: [
            Flexible(child: Text(context.tr(LocaleKeys.notices_title))),
            if (unreadCount > 0) ...[
              const SizedBox(width: Gap.sm),
              Badge(
                largeSize: 22,
                padding: const EdgeInsets.symmetric(horizontal: Gap.sm),
                backgroundColor: Theme.of(context).colorScheme.primary,
                textColor: Theme.of(context).colorScheme.onPrimary,
                textStyle: Theme.of(context).textTheme.labelMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
                label: Text(
                  count,
                  semanticsLabel: context.tr(
                    LocaleKeys.notices_unread_count,
                    args: [count],
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (onMarkAllRead != null)
            TextButton(
              onPressed: unreadCount > 0 ? onMarkAllRead : null,
              child: Text(context.tr(LocaleKeys.notices_mark_all_read)),
            ),
          IconButton(
            onPressed: onOpenSettings,
            tooltip: context.tr(LocaleKeys.settings_title),
            icon: const Icon(Icons.tune),
          ),
        ],
      ),
    );
  }
}
