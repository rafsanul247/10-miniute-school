// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_board_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeBoardController)
final noticeBoardControllerProvider = NoticeBoardControllerProvider._();

final class NoticeBoardControllerProvider
    extends $AsyncNotifierProvider<NoticeBoardController, NoticeBoard> {
  NoticeBoardControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeBoardControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeBoardControllerHash();

  @$internal
  @override
  NoticeBoardController create() => NoticeBoardController();
}

String _$noticeBoardControllerHash() =>
    r'959cbbd379ccd35780ec05e71f0fc64449ce3712';

abstract class _$NoticeBoardController extends $AsyncNotifier<NoticeBoard> {
  FutureOr<NoticeBoard> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<NoticeBoard>, NoticeBoard>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticeBoard>, NoticeBoard>,
              AsyncValue<NoticeBoard>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
