import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/models.dart';
import '../theme/app_theme.dart';
import 'brand_mark.dart';
import 'illustrations.dart';

class ProofFrame extends StatelessWidget {
  const ProofFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width > 620;

    return ColoredBox(
      color: isWide ? ProofColors.night : ProofColors.flour,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (isWide)
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    ProofColors.night,
                    ProofColors.proofDeep.withValues(alpha: 0.82),
                    ProofColors.night,
                  ],
                ),
              ),
            ),
          if (isWide)
            Positioned(
              left: 48,
              top: 0,
              bottom: 0,
              child: Center(
                child: RotatedBox(
                  quarterTurns: 3,
                  child: Text(
                    'PROOF  /  SOURDOUGH FIELD NOTES',
                    style: ProofText.mono(
                      context,
                      size: 10,
                      color: ProofColors.flour.withValues(alpha: 0.48),
                      letterSpacing: 3.2,
                    ),
                  ),
                ),
              ),
            ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: ProofColors.flour,
                  boxShadow: isWide
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.45),
                            blurRadius: 60,
                            offset: const Offset(0, 24),
                          ),
                        ]
                      : null,
                ),
                child: ClipRect(child: child),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProofPage extends StatelessWidget {
  const ProofPage({
    super.key,
    required this.children,
    this.header,
    this.bottomNav,
    this.padding = const EdgeInsets.fromLTRB(20, 0, 20, 28),
    this.background = ProofColors.flour,
    this.safeTop = true,
    this.scrollable = true,
  });

  final List<Widget> children;
  final Widget? header;
  final Widget? bottomNav;
  final EdgeInsets padding;
  final Color background;
  final bool safeTop;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );

    return ProofGrain(
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          top: safeTop,
          bottom: false,
          child: Column(
            children: [
              ?header,
              Expanded(
                child: scrollable
                    ? SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: padding.copyWith(
                          bottom: padding.bottom + (bottomNav == null ? 0 : 8),
                        ),
                        child: content,
                      )
                    : Padding(padding: padding, child: content),
              ),
            ],
          ),
        ),
        bottomNavigationBar: bottomNav,
      ),
    );
  }
}

class ProofHeader extends StatelessWidget {
  const ProofHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.onBack,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(20, 14, 20, 18),
    this.titleSize = 38,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;
  final EdgeInsets padding;
  final double titleSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (onBack != null) ...[
                IconSquare(
                  icon: Icons.arrow_back_rounded,
                  onTap: onBack,
                  size: 40,
                ),
                const SizedBox(width: 12),
              ] else ...[
                const ProofMark(size: 34),
                const SizedBox(width: 10),
              ],
              if (eyebrow != null)
                Expanded(
                  child: Text(
                    eyebrow!.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: ProofText.mono(
                      context,
                      size: 9.5,
                      letterSpacing: 1.4,
                      color: ProofColors.muted,
                    ),
                  ),
                )
              else
                const Spacer(),
              ?trailing,
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: ProofText.display(
              context,
              size: titleSize,
              height: 0.94,
              letterSpacing: -0.9,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 10),
            Text(
              subtitle!,
              style: ProofText.body(
                context,
                size: 14,
                height: 1.45,
                color: ProofColors.muted,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ProofCard extends StatelessWidget {
  const ProofCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.onTap,
    this.color = ProofColors.paper,
    this.borderColor = ProofColors.line,
    this.radius = 22,
    this.boxShadow = true,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Color color;
  final Color borderColor;
  final double radius;
  final bool boxShadow;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor),
        boxShadow: boxShadow
            ? [
                BoxShadow(
                  color: ProofColors.ink.withValues(alpha: 0.045),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: child,
    );
    if (onTap == null) return card;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Material(
        color: Colors.transparent,
        child: InkWell(onTap: onTap, child: card),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  const SectionLabel(
    this.label, {
    super.key,
    this.trailing,
    this.padding = const EdgeInsets.only(top: 24, bottom: 10),
  });

  final String label;
  final Widget? trailing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              label.toUpperCase(),
              style: ProofText.mono(
                context,
                size: 9.5,
                letterSpacing: 1.55,
                color: ProofColors.muted,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class ProofPill extends StatelessWidget {
  const ProofPill({
    super.key,
    required this.label,
    this.color = ProofColors.proof,
    this.background = ProofColors.proofSoft,
    this.icon,
    this.compact = false,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 5 : 7,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 5),
          ],
          Text(
            label.toUpperCase(),
            style: ProofText.mono(
              context,
              size: compact ? 7.5 : 8.5,
              letterSpacing: 0.9,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon = Icons.arrow_forward_rounded,
    this.color = ProofColors.ink,
    this.foreground = ProofColors.paper,
    this.height = 54,
  });

  final String label;
  final VoidCallback onTap;
  final IconData icon;
  final Color color;
  final Color foreground;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foreground,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: ProofText.body(
                context,
                size: 14,
                weight: FontWeight.w700,
                color: foreground,
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, size: 18),
          ],
        ),
      ),
    );
  }
}

class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.color = ProofColors.ink,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color.withValues(alpha: 0.26)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 17),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: ProofText.body(
                context,
                size: 13,
                weight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class IconSquare extends StatelessWidget {
  const IconSquare({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 42,
    this.color = ProofColors.ink,
    this.background = ProofColors.paper,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    final child = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.32),
        border: Border.all(color: ProofColors.line),
      ),
      child: Icon(icon, size: size * 0.46, color: color),
    );
    if (onTap == null) return child;
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.32),
      child: Material(
        color: Colors.transparent,
        child: InkWell(onTap: onTap, child: child),
      ),
    );
  }
}

class StatBlock extends StatelessWidget {
  const StatBlock({
    super.key,
    required this.value,
    required this.label,
    this.color = ProofColors.ink,
    this.align = CrossAxisAlignment.start,
  });

  final String value;
  final String label;
  final Color color;
  final CrossAxisAlignment align;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        Text(
          value,
          style: ProofText.display(
            context,
            size: 27,
            height: 1,
            color: color,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label.toUpperCase(),
          style: ProofText.mono(
            context,
            size: 8,
            letterSpacing: 1.1,
            color: ProofColors.muted,
          ),
        ),
      ],
    );
  }
}

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    required this.child,
    this.size = 132,
    this.stroke = 9,
    this.color = ProofColors.proof,
    this.track = ProofColors.line,
  });

  final double value;
  final Widget child;
  final double size;
  final double stroke;
  final Color color;
  final Color track;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          value: value,
          stroke: stroke,
          color: color,
          track: track,
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.value,
    required this.stroke,
    required this.color,
    required this.track,
  });

  final double value;
  final double stroke;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = rect.center;
    final radius = (size.shortestSide - stroke) / 2;
    final trackPaint = Paint()
      ..color = track
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -1.5708,
      6.28318 * value,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.color != color ||
        oldDelegate.track != track;
  }
}

class RatingDots extends StatelessWidget {
  const RatingDots({
    super.key,
    required this.value,
    required this.onChanged,
    this.color = ProofColors.crust,
  });

  final double value;
  final ValueChanged<double> onChanged;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        final filled = index < value.round();
        return GestureDetector(
          onTap: () => onChanged((index + 1).toDouble()),
          child: Container(
            width: 30,
            height: 30,
            margin: const EdgeInsets.only(right: 5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled ? color : ProofColors.paper,
              border: Border.all(
                color: filled ? color : ProofColors.lineStrong,
              ),
            ),
            child: filled
                ? const Icon(Icons.check_rounded, size: 15, color: ProofColors.paper)
                : null,
          ),
        );
      }),
    );
  }
}

class TaskRow extends StatelessWidget {
  const TaskRow({
    super.key,
    required this.task,
    this.onTap,
  });

  final DayTask task;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final active = task.active;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.done
                    ? ProofColors.proof
                    : active
                    ? ProofColors.butterSoft
                    : ProofColors.paper,
                border: Border.all(
                  color: task.done
                      ? ProofColors.proof
                      : active
                      ? ProofColors.butter
                      : ProofColors.lineStrong,
                ),
              ),
              child: Icon(
                task.done
                    ? Icons.check_rounded
                    : active
                    ? Icons.circle
                    : Icons.circle_outlined,
                size: task.done ? 16 : 8,
                color: task.done
                    ? ProofColors.paper
                    : active
                    ? ProofColors.crust
                    : ProofColors.lineStrong,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: ProofText.body(
                      context,
                      size: 14,
                      weight: FontWeight.w700,
                      color: task.done ? ProofColors.muted : ProofColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    task.note,
                    style: ProofText.body(
                      context,
                      size: 11,
                      color: ProofColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              task.time,
              style: ProofText.mono(
                context,
                size: 9,
                color: active ? ProofColors.crust : ProofColors.muted,
              ),
            ),
            if (active) ...[
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_rounded, size: 15, color: ProofColors.crust),
            ],
          ],
        ),
      ),
    );
  }
}

class BakeListCard extends StatelessWidget {
  const BakeListCard({
    super.key,
    required this.bake,
    required this.onTap,
  });

  final Bake bake;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ProofCard(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 102,
            height: 88,
            decoration: BoxDecoration(
              color: ProofColors.flourDeep,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: BreadPortrait(
                seed: bake.seed,
                width: 96,
                height: 76,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        bake.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ProofText.display(
                          context,
                          size: 20,
                          height: 1,
                          letterSpacing: -0.4,
                        ),
                      ),
                    ),
                    ScoreBadge(score: bake.score),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  bake.date,
                  style: ProofText.mono(
                    context,
                    size: 8.5,
                    color: ProofColors.muted,
                  ),
                ),
                const SizedBox(height: 9),
                Row(
                  children: [
                    ProofPill(
                      label: '${bake.hydration}% H2O',
                      color: ProofColors.proof,
                      background: ProofColors.proofSoft,
                      compact: true,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        bake.subtitle.replaceFirst(
                          '${bake.hydration}% hydration · ',
                          '',
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ProofText.body(
                          context,
                          size: 10.5,
                          color: ProofColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScoreBadge extends StatelessWidget {
  const ScoreBadge({super.key, required this.score, this.size = 38});

  final int score;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ProofColors.butterSoft,
        border: Border.all(color: ProofColors.butter),
      ),
      child: Center(
        child: Text(
          '$score',
          style: ProofText.mono(
            context,
            size: size * 0.26,
            color: ProofColors.crustDeep,
          ),
        ),
      ),
    );
  }
}

class ArticleListCard extends StatelessWidget {
  const ArticleListCard({
    super.key,
    required this.article,
    required this.onTap,
    this.variant = 0,
  });

  final Article article;
  final VoidCallback onTap;
  final int variant;

  @override
  Widget build(BuildContext context) {
    return ProofCard(
      onTap: onTap,
      padding: const EdgeInsets.all(13),
      child: Row(
        children: [
          ArticleGlyph(
            accent: article.accent,
            background: article.accentSoft,
            variant: variant,
            size: 72,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      article.category.toUpperCase(),
                      style: ProofText.mono(
                        context,
                        size: 8,
                        letterSpacing: 1.1,
                        color: article.accent,
                      ),
                    ),
                    Text(
                      '  ·  ${article.minutes} MIN',
                      style: ProofText.mono(
                        context,
                        size: 8,
                        letterSpacing: 1.1,
                        color: ProofColors.muted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  article.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: ProofText.display(
                    context,
                    size: 20,
                    height: 1.02,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_rounded,
            size: 16,
            color: ProofColors.muted,
          ),
        ],
      ),
    );
  }
}

class FlourCard extends StatelessWidget {
  const FlourCard({super.key, required this.flour});

  final Flour flour;

  @override
  Widget build(BuildContext context) {
    final ratio = (flour.remaining / flour.total).clamp(0.0, 1.0);
    return ProofCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: flour.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  flour.name,
                  style: ProofText.body(
                    context,
                    size: 14,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                '${flour.remaining.toStringAsFixed(1)} / ${flour.total.toStringAsFixed(1)} kg',
                style: ProofText.mono(
                  context,
                  size: 8.5,
                  color: ProofColors.muted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            flour.mill,
            style: ProofText.body(
              context,
              size: 11,
              color: ProofColors.muted,
            ),
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 7,
              backgroundColor: ProofColors.flourDeep,
              valueColor: AlwaysStoppedAnimation(flour.color),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ProofPill(
                label: '${flour.protein} protein',
                color: ProofColors.inkSoft,
                background: ProofColors.flourDeep,
                compact: true,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  flour.note,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ProofText.body(
                    context,
                    size: 10.5,
                    color: ProofColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProofBottomNav extends StatelessWidget {
  const ProofBottomNav({
    super.key,
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.wb_sunny_outlined, Icons.wb_sunny_rounded, 'Today', '/today'),
      (Icons.menu_book_outlined, Icons.menu_book_rounded, 'Journal', '/journal'),
      (Icons.auto_awesome_outlined, Icons.auto_awesome, 'Learn', '/learn'),
      (Icons.person_outline_rounded, Icons.person_rounded, 'You', '/you'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: ProofColors.paper,
        border: Border(top: BorderSide(color: ProofColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
          child: Row(
            children: List.generate(items.length, (i) {
              final active = i == index;
              final item = items[i];
              return Expanded(
                child: InkWell(
                  onTap: () => context.go(item.$4),
                  borderRadius: BorderRadius.circular(16),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: active ? ProofColors.proofSoft : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          active ? item.$2 : item.$1,
                          size: 20,
                          color: active ? ProofColors.proof : ProofColors.muted,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.$3.toUpperCase(),
                          style: ProofText.mono(
                            context,
                            size: 7.5,
                            letterSpacing: 0.9,
                            color: active ? ProofColors.proof : ProofColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class TimelineStep extends StatelessWidget {
  const TimelineStep({
    super.key,
    required this.step,
    required this.index,
    required this.currentIndex,
    this.onTap,
  });

  final BakeStep step;
  final int index;
  final int currentIndex;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final done = index < currentIndex;
    final active = index == currentIndex;
    final color = done
        ? ProofColors.proof
        : active
        ? ProofColors.crust
        : ProofColors.lineStrong;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done || active ? color : ProofColors.paper,
                    border: Border.all(color: color),
                  ),
                  child: Icon(
                    done
                        ? Icons.check_rounded
                        : active
                        ? Icons.play_arrow_rounded
                        : Icons.circle,
                    size: done ? 15 : active ? 16 : 7,
                    color: done || active ? ProofColors.paper : ProofColors.lineStrong,
                  ),
                ),
                if (index < 7)
                  Container(
                    width: 1.5,
                    height: 58,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    color: done ? ProofColors.proof.withValues(alpha: 0.4) : ProofColors.line,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: active ? ProofColors.paper : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: active ? ProofColors.crustSoft : Colors.transparent,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          step.label,
                          style: ProofText.body(
                            context,
                            size: 14,
                            weight: FontWeight.w700,
                            color: done ? ProofColors.muted : ProofColors.ink,
                          ),
                        ),
                      ),
                      Text(
                        step.time,
                        style: ProofText.mono(
                          context,
                          size: 8.5,
                          color: active ? ProofColors.crust : ProofColors.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    active ? step.detail : step.duration,
                    maxLines: active ? 3 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: ProofText.body(
                      context,
                      size: 11,
                      height: 1.35,
                      color: done ? ProofColors.muted : ProofColors.inkSoft,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
