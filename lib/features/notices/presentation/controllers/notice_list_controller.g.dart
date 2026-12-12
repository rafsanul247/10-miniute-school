// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_list_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeListController)
final noticeListControllerProvider = NoticeListControllerProvider._();

final class NoticeListControllerProvider
    extends $NotifierProvider<NoticeListController, NoticeListView> {
  NoticeListControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeListControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeListControllerHash();

  @$internal
  @override
  NoticeListController create() => NoticeListController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeListView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeListView>(value),
    );
  }
}

String _$noticeListControllerHash() =>
    r'e672798f2e0d528282e63d92a925a59b0d98536a';

abstract class _$NoticeListController extends $Notifier<NoticeListView> {
  NoticeListView build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeListView, NoticeListView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeListView, NoticeListView>,
              NoticeListView,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
