import 'package:flutter/material.dart';
import 'package:oc_liquid_glass/oc_liquid_glass.dart';

import '../shared/animated_background.dart';
import '../shared/content_widgets.dart';

class OcShell extends StatefulWidget {
  const OcShell({super.key});

  @override
  State<OcShell> createState() => _OcShellState();
}

class _OcShellState extends State<OcShell> {
  int _index = 1;

  @override
  Widget build(BuildContext context) {
    final pages = [
      StatsContent(wrap: _ocWrap),
      HomeContent(wrap: _ocWrap),
      SettingsContent(wrap: _ocWrap),
    ];

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AnimatedBackground(),
          OCLiquidGlassGroup(
            settings: const OCLiquidGlassSettings(
              refractStrength: -0.06,
              blurRadiusPx: 2,
              specStrength: 10,
              blendPx: 20,
            ),
            child: Stack(
              children: [
                Column(
                  children: [
                    const DemoHeader(
                      title: 'OC Liquid Glass',
                      subtitle: 'Shader droplet demo',
                      packageName: 'oc_liquid_glass',
                    ),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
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
                  child: _OcBottomNav(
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

  Widget _ocWrap({
    required Widget child,
    double radius = 20,
    EdgeInsetsGeometry? padding,
    double? width,
    double? height,
  }) {
    return OCLiquidGlass(
      width: width,
      height: height,
      borderRadius: radius,
      color: Colors.white.withValues(alpha: 0.08),
      shadow: BoxShadow(
        color: Colors.black.withValues(alpha: 0.18),
        blurRadius: 24,
      ),
      child: Container(
        padding: padding ?? const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        child: child,
      ),
    );
  }
}

class _OcBottomNav extends StatelessWidget {
  const _OcBottomNav({required this.index, required this.onChanged});

  final int index;
  final ValueChanged<int> onChanged;

  static const _items = [
    (Icons.bar_chart, 'Thống kê'),
    (Icons.home_rounded, 'Trang chủ'),
    (Icons.settings, 'Cài đặt'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < _items.length; i++) ...[
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedScale(
                scale: index == i ? 1.05 : 1,
                duration: const Duration(milliseconds: 180),
                child: OCLiquidGlass(
                  height: 64,
                  borderRadius: 24,
                  color: Colors.white.withValues(
                    alpha: index == i ? 0.16 : 0.08,
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _items[i].$1,
                          color: index == i
                              ? const Color(0xFF67E8F9)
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
    );
  }
}
