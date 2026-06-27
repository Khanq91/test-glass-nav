import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';

import '../shared/animated_background.dart';
import '../shared/content_widgets.dart';

class WidgetsShell extends StatefulWidget {
  const WidgetsShell({
    super.key,
    this.initialQuality = GlassQuality.standard,
  });

  final GlassQuality initialQuality;

  @override
  State<WidgetsShell> createState() => _WidgetsShellState();
}

class _WidgetsShellState extends State<WidgetsShell> {
  int _index = 1;
  int _featureIndex = 0;
  bool _securityEnabled = true;
  double _glassIntensity = 0.68;

  @override
  Widget build(BuildContext context) {
    final quality = widget.initialQuality;
    final pages = [
      StatsContent(wrap: _widgetsWrap),
      WidgetsFeatureContent(
        wrap: _widgetsWrap,
        quality: quality,
        featureIndex: _featureIndex,
        onFeatureChanged: (value) => setState(() => _featureIndex = value),
        securityEnabled: _securityEnabled,
        onSecurityChanged: (value) => setState(() => _securityEnabled = value),
        glassIntensity: _glassIntensity,
        onGlassIntensityChanged: (value) =>
            setState(() => _glassIntensity = value),
      ),
      SettingsContent(wrap: _widgetsWrap),
    ];

    return GlassScaffold(
      background: const AnimatedBackground(),
      settings: const LiquidGlassSettings(
        thickness: 26,
        blur: 8,
        lightIntensity: 0.7,
        saturation: 1.35,
      ),
      edgeToEdge: true,
      body: Column(
        children: [
          const DemoHeader(
            title: 'Liquid Glass Widgets',
            subtitle: 'High-level widget kit',
            packageName: 'liquid_glass_widgets',
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 240),
              child: KeyedSubtree(key: ValueKey(_index), child: pages[_index]),
            ),
          ),
        ],
      ),
      bottomBar: quality == GlassQuality.premium
          ? GlassTabBar.bottom(
              selectedIndex: _index,
              onTabSelected: (value) => setState(() => _index = value),
              tabs: const [
                GlassTab(icon: Icon(Icons.bar_chart), label: 'Thống kê'),
                GlassTab(icon: Icon(Icons.auto_awesome), label: 'Showcase'),
                GlassTab(icon: Icon(Icons.settings), label: 'Cài đặt'),
              ],
              selectedIconColor: const Color(0xFFFFA3B5),
              selectedLabelColor: Colors.white,
              unselectedIconColor: Colors.white70,
              unselectedLabelColor: Colors.white70,
              quality: quality,
              maskingQuality: MaskingQuality.high,
              tabWidth: 96,
              spacing: 10,
              barHeight: 70,
              labelFontSize: 11,
              iconLabelSpacing: 5,
              indicatorExpansion: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              settings: const LiquidGlassSettings(
                thickness: 30,
                blur: 8,
                lightIntensity: 0.72,
                saturation: 1.4,
              ),
            )
          : _LightweightWidgetsBottomNav(
              selectedIndex: _index,
              quality: quality,
              onChanged: (value) => setState(() => _index = value),
            ),
    );
  }

  Widget _widgetsWrap({
    required Widget child,
    double radius = 20,
    EdgeInsetsGeometry? padding,
    double? width,
    double? height,
  }) {
    return GlassCard(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(14),
      shape: LiquidRoundedSuperellipse(borderRadius: radius),
      quality: widget.initialQuality,
      child: child,
    );
  }
}

class _LightweightWidgetsBottomNav extends StatelessWidget {
  const _LightweightWidgetsBottomNav({
    required this.selectedIndex,
    required this.quality,
    required this.onChanged,
  });

  final int selectedIndex;
  final GlassQuality quality;
  final ValueChanged<int> onChanged;

  static const _items = [
    (Icons.bar_chart, 'Thống kê'),
    (Icons.auto_awesome, 'Showcase'),
    (Icons.settings, 'Cài đặt'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(20, 0, 20, 14),
      child: GlassContainer(
        height: 72,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        shape: const LiquidRoundedSuperellipse(borderRadius: 28),
        quality: quality,
        child: Row(
          children: [
            for (var i = 0; i < _items.length; i++)
              Expanded(
                child: _LightweightNavItem(
                  icon: _items[i].$1,
                  label: _items[i].$2,
                  selected: selectedIndex == i,
                  onTap: () => onChanged(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LightweightNavItem extends StatelessWidget {
  const _LightweightNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 56,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected
                ? Colors.white.withValues(alpha: 0.18)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 24,
                color: selected ? const Color(0xFFFFA3B5) : Colors.white70,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? Colors.white : Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WidgetsFeatureContent extends StatelessWidget {
  const WidgetsFeatureContent({
    super.key,
    required this.wrap,
    required this.quality,
    required this.featureIndex,
    required this.onFeatureChanged,
    required this.securityEnabled,
    required this.onSecurityChanged,
    required this.glassIntensity,
    required this.onGlassIntensityChanged,
  });

  final GlassWrap wrap;
  final GlassQuality quality;
  final int featureIndex;
  final ValueChanged<int> onFeatureChanged;
  final bool securityEnabled;
  final ValueChanged<bool> onSecurityChanged;
  final double glassIntensity;
  final ValueChanged<double> onGlassIntensityChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 118),
      children: [
        const Text(
          'Widget showcase',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Đang chạy ở ${_qualityLabel(quality)} mode từ launcher.',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
        ),
        const SizedBox(height: 16),
        GlassSegmentedControl(
          segments: const [
            GlassSegment(icon: Icon(Icons.dashboard), label: 'Cards'),
            GlassSegment(icon: Icon(Icons.touch_app), label: 'Controls'),
            GlassSegment(icon: Icon(Icons.tune), label: 'Feedback'),
          ],
          selectedIndex: featureIndex,
          onSegmentSelected: onFeatureChanged,
          height: 52,
          selectedIconColor: Colors.white,
          unselectedIconColor: Colors.white70,
          quality: quality,
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          child: KeyedSubtree(
            key: ValueKey(featureIndex),
            child: switch (featureIndex) {
              0 => _CardsPanel(wrap: wrap, quality: quality),
              1 => _ControlsPanel(
                  wrap: wrap,
                  quality: quality,
                  securityEnabled: securityEnabled,
                  onSecurityChanged: onSecurityChanged,
                  glassIntensity: glassIntensity,
                  onGlassIntensityChanged: onGlassIntensityChanged,
                ),
              _ => _FeedbackPanel(
                  wrap: wrap,
                  quality: quality,
                  glassIntensity: glassIntensity,
                ),
            },
          ),
        ),
      ],
    );
  }
}

class _CardsPanel extends StatelessWidget {
  const _CardsPanel({required this.wrap, required this.quality});

  final GlassWrap wrap;
  final GlassQuality quality;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GlassContainer(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          shape: const LiquidRoundedSuperellipse(borderRadius: 28),
          quality: quality,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GlassBadge(
                    count: 7,
                    quality: quality,
                    child: GlassButton(
                      icon: const Icon(Icons.notifications),
                      onTap: () {},
                      quality: quality,
                    ),
                  ),
                  const SizedBox(width: 12),
                  GlassChip(
                    label: 'Premium',
                    selected: true,
                    icon: const Icon(Icons.workspace_premium),
                    onTap: () {},
                    quality: quality,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text(
                'GlassContainer + GlassBadge + GlassChip',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Các widget này tự xử lý layer, shape, glow và fallback rendering.',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        wrap(
          child: Row(
            children: [
              const Icon(Icons.layers, color: Color(0xFF67E8F9)),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'GlassCard vẫn dùng được trong layout chung của app.',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              GlassChip(
                label: 'Stable',
                selected: true,
                onTap: () {},
                quality: quality,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String _qualityLabel(GlassQuality quality) {
  return switch (quality) {
    GlassQuality.standard => 'Standard',
    GlassQuality.minimal => 'Minimal',
    GlassQuality.premium => 'Premium',
  };
}

class _ControlsPanel extends StatelessWidget {
  const _ControlsPanel({
    required this.wrap,
    required this.quality,
    required this.securityEnabled,
    required this.onSecurityChanged,
    required this.glassIntensity,
    required this.onGlassIntensityChanged,
  });

  final GlassWrap wrap;
  final GlassQuality quality;
  final bool securityEnabled;
  final ValueChanged<bool> onSecurityChanged;
  final double glassIntensity;
  final ValueChanged<double> onGlassIntensityChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        wrap(
          child: Row(
            children: [
              const Icon(Icons.security, color: Color(0xFF34D399)),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'GlassSwitch với animation kiểu iOS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              GlassSwitch(
                value: securityEnabled,
                onChanged: onSecurityChanged,
                quality: quality,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        wrap(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GlassSlider',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              GlassSlider(
                value: glassIntensity,
                onChanged: onGlassIntensityChanged,
                activeColor: const Color(0xFF67E8F9),
                label: '${(glassIntensity * 100).round()}%',
                quality: quality,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: GlassButton.custom(
                onTap: () {},
                height: 54,
                shape: const LiquidRoundedSuperellipse(borderRadius: 20),
                quality: quality,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.bolt, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Action',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            GlassButton(
              icon: const Icon(Icons.favorite),
              iconColor: const Color(0xFFFFA3B5),
              onTap: () {},
              quality: quality,
            ),
          ],
        ),
      ],
    );
  }
}

class _FeedbackPanel extends StatelessWidget {
  const _FeedbackPanel({
    required this.wrap,
    required this.quality,
    required this.glassIntensity,
  });

  final GlassWrap wrap;
  final GlassQuality quality;
  final double glassIntensity;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        wrap(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'GlassProgressIndicator.linear',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 16),
              GlassProgressIndicator.linear(
                value: glassIntensity,
                color: const Color(0xFF67E8F9),
                minWidth: double.infinity,
                quality: quality,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        wrap(
          child: Row(
            children: [
              GlassProgressIndicator.circular(
                value: null,
                size: 32,
                color: const Color(0xFFFFD166),
                quality: quality,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Circular indicator hỗ trợ cả determinate và indeterminate.',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.82)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GlassTextField.search(
          placeholder: 'GlassTextField.search demo',
          prefixIcon: const Icon(Icons.search),
          quality: quality,
        ),
      ],
    );
  }
}
