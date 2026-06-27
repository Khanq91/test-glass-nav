import 'package:flutter/material.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../shared/animated_background.dart';
import '../shared/content_widgets.dart';

class RendererShell extends StatefulWidget {
  const RendererShell({super.key});

  @override
  State<RendererShell> createState() => _RendererShellState();
}

class _RendererShellState extends State<RendererShell> {
  int _index = 1;

  @override
  Widget build(BuildContext context) {
    final pages = [
      StatsContent(wrap: _rendererWrap),
      HomeContent(wrap: _rendererWrap),
      SettingsContent(wrap: _rendererWrap),
    ];

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AnimatedBackground(),
          LiquidGlassLayer(
            settings: const LiquidGlassSettings(
              thickness: 24,
              blur: 7,
              chromaticAberration: 0.012,
              lightIntensity: 0.65,
              saturation: 1.35,
            ),
            child: Stack(
              children: [
                Column(
                  children: [
                    const DemoHeader(
                      title: 'Liquid Glass Renderer',
                      subtitle: 'Raw shader renderer',
                      packageName: 'liquid_glass_renderer',
                    ),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 240),
                        child: KeyedSubtree(
                          key: ValueKey(_index),
                          child: pages[_index],
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: MediaQuery.paddingOf(context).bottom + 14,
                  child: _RendererBottomNav(
                    index: _index,
                    onChanged: (value) => setState(() => _index = value),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _rendererWrap({
    required Widget child,
    double radius = 20,
    EdgeInsetsGeometry? padding,
    double? width,
    double? height,
  }) {
    return FakeGlass.inLayer(
      shape: LiquidRoundedSuperellipse(borderRadius: radius),
      child: Container(
        width: width,
        height: height,
        padding: padding ?? const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
        ),
        child: child,
      ),
    );
  }
}

class _RendererBottomNav extends StatelessWidget {
  const _RendererBottomNav({required this.index, required this.onChanged});

  final int index;
  final ValueChanged<int> onChanged;

  static const _items = [
    (Icons.bar_chart, 'Thống kê'),
    (Icons.home_rounded, 'Trang chủ'),
    (Icons.settings, 'Cài đặt'),
  ];

  @override
  Widget build(BuildContext context) {
    return LiquidGlassBlendGroup(
      blend: 18,
      child: Row(
        children: [
          for (var i = 0; i < _items.length; i++) ...[
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(i),
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 180),
                  scale: index == i ? 1.05 : 1,
                  child: LiquidGlass.grouped(
                    shape: const LiquidRoundedSuperellipse(borderRadius: 24),
                    child: Container(
                      height: 64,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _items[i].$1,
                            color: index == i
                                ? const Color(0xFFFDE68A)
                                : Colors.white,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _items[i].$2,
                            style: TextStyle(
                              color: Colors.white.withValues(
                                alpha: index == i ? 1 : 0.68,
                              ),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (i != _items.length - 1) const SizedBox(width: 10),
          ],
        ],
      ),
    );
  }
}
