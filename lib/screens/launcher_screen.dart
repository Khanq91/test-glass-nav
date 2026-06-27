import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../package_oc/oc_shell.dart';
import '../package_renderer/renderer_shell.dart';
import '../package_widgets/widgets_shell.dart';
import '../shared/animated_background.dart';

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({super.key});

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {
  bool _widgetsExpanded = false;

  @override
  Widget build(BuildContext context) {
    final demos = [
      _DemoEntry(
        title: 'OC Liquid Glass',
        subtitle: 'GPU shader droplet style',
        icon: Icons.water_drop,
        accent: const Color(0xFF22D3EE),
        page: const OcShell(),
      ),
      _DemoEntry(
        title: 'Liquid Glass Renderer',
        subtitle: 'Raw renderer + blended nav',
        icon: Icons.blur_on,
        accent: const Color(0xFFFBBF24),
        page: const RendererShell(),
      ),
    ];

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AnimatedBackground(),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
              children: [
                const Text(
                  'Liquid Glass\nComparison',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    height: 1.05,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'So sánh trực quan 3 package trên cùng mock data và bottom navigation.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.76),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 28),
                for (final demo in demos) ...[
                  _LauncherCard(demo: demo),
                  const SizedBox(height: 14),
                ],
                _WidgetsLauncherCard(
                  expanded: _widgetsExpanded,
                  onToggle: () =>
                      setState(() => _widgetsExpanded = !_widgetsExpanded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WidgetsLauncherCard extends StatelessWidget {
  const _WidgetsLauncherCard({
    required this.expanded,
    required this.onToggle,
  });

  final bool expanded;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final modes = [
      _QualityEntry(
        label: 'Standard',
        subtitle: 'Lightweight shader, recommended default',
        icon: Icons.speed,
        quality: GlassQuality.standard,
      ),
      _QualityEntry(
        label: 'Minimal',
        subtitle: 'Shader-free fallback, lightest mode',
        icon: Icons.battery_saver,
        quality: GlassQuality.minimal,
      ),
      _QualityEntry(
        label: 'Premium',
        subtitle: 'Best visuals, heavier on older GPUs',
        icon: Icons.auto_awesome,
        quality: GlassQuality.premium,
      ),
    ];

    return Material(
      color: Colors.white.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: AnimatedSize(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              InkWell(
                onTap: onToggle,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFB7185).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(
                          Icons.widgets,
                          color: Color(0xFFFB7185),
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Liquid Glass Widgets',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Chọn quality mode trước khi mở demo',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                      AnimatedRotation(
                        turns: expanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 180),
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          color: Colors.white.withValues(alpha: 0.75),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (expanded) ...[
                Divider(height: 1, color: Colors.white.withValues(alpha: 0.12)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
                  child: Column(
                    children: [
                      for (final mode in modes) ...[
                        _QualityRow(mode: mode),
                        if (mode != modes.last) const SizedBox(height: 8),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _QualityRow extends StatelessWidget {
  const _QualityRow({required this.mode});

  final _QualityEntry mode;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _pushDemo(
          context,
          WidgetsShell(initialQuality: mode.quality),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Icon(mode.icon, color: const Color(0xFFFFA3B5), size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mode.label,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      mode.subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.66),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white.withValues(alpha: 0.65),
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LauncherCard extends StatelessWidget {
  const _LauncherCard({required this.demo});

  final _DemoEntry demo;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _pushDemo(context, demo.page),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: demo.accent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(demo.icon, color: demo.accent, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      demo.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      demo.subtitle,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.white.withValues(alpha: 0.7),
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }

}

void _pushDemo(BuildContext context, Widget page) {
  Navigator.of(context).push(
    PageRouteBuilder<void>(
      pageBuilder: (_, _, _) => page,
      transitionDuration: const Duration(milliseconds: 360),
      transitionsBuilder: (_, animation, _, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    ),
  );
}

class _DemoEntry {
  const _DemoEntry({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accent,
    required this.page,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accent;
  final Widget page;
}

class _QualityEntry {
  const _QualityEntry({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.quality,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final GlassQuality quality;
}
