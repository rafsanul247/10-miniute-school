import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_tokens.dart';
import '../../../../core/l10n/locale_keys.g.dart';

/// Placeholder rows that gently pulse while the first load runs.
class NoticeSkeletons extends StatefulWidget {
  const NoticeSkeletons({super.key});

  @override
  State<NoticeSkeletons> createState() => _NoticeSkeletonsState();
}

class _NoticeSkeletonsState extends State<NoticeSkeletons>
    with SingleTickerProviderStateMixin {
  late final _pulse = AnimationController(vsync: this, duration: Motion.pulse);
  late final _opacity = Tween<double>(begin: 1, end: 0.45).animate(_pulse);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Stay still for people who turned animations off.
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.value = 0;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.tr(LocaleKeys.notices_loading),
    liveRegion: true,
    child: FadeTransition(
      opacity: _opacity,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
        itemCount: 6,
        itemBuilder: (context, index) => const _SkeletonRow(),
      ),
    ),
  );
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: Gap.sm),
    child: Row(
      children: [
        _Block(width: 56, height: 56, radius: Corner.tile),
        SizedBox(width: Gap.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Block(height: 14),
              SizedBox(height: Gap.sm),
              FractionallySizedBox(widthFactor: 0.6, child: _Block(height: 14)),
            ],
          ),
        ),
      ],
    ),
  );
}

class _Block extends StatelessWidget {
  const _Block({this.width, required this.height, this.radius = Corner.line});

  final double? width;
  final double height;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: NoticeColors.of(context).skeleton,
      borderRadius: radius,
    ),
  );
}
