import 'package:flutter/material.dart';

import 'mock_data.dart';

typedef GlassWrap =
    Widget Function({
      required Widget child,
      double radius,
      EdgeInsetsGeometry? padding,
      double? width,
      double? height,
    });

class DemoHeader extends StatelessWidget {
  const DemoHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.packageName,
  });

  final String title;
  final String subtitle;
  final String packageName;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
        child: Row(
          children: [
            IconButton.filledTonal(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$subtitle · $packageName',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.72),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatsContent extends StatelessWidget {
  const StatsContent({super.key, required this.wrap});

  final GlassWrap wrap;

  @override
  Widget build(BuildContext context) {
    return _ContentScroll(
      children: [
        _TitleBlock(title: 'Thống kê tháng 6', subtitle: 'Tổng quan tài chính'),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: wrap(
                radius: 24,
                child: _MetricCard(
                  icon: Icons.arrow_upward,
                  label: 'Thu nhập',
                  value: '12.4M',
                  color: const Color(0xFF34D399),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: wrap(
                radius: 24,
                child: _MetricCard(
                  icon: Icons.arrow_downward,
                  label: 'Chi tiêu',
                  value: '8.2M',
                  color: const Color(0xFFFB7185),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        for (final item in kStatsList) ...[
          wrap(child: _ListRow(item: item)),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key, required this.wrap});

  final GlassWrap wrap;

  @override
  Widget build(BuildContext context) {
    return _ContentScroll(
      children: [
        wrap(
          radius: 28,
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Số dư khả dụng',
                style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
              ),
              const SizedBox(height: 8),
              const Text(
                '4,200,000 VND',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 18),
              const Row(
                children: [
                  _MiniPill(icon: Icons.trending_up, text: '+18%'),
                  SizedBox(width: 8),
                  _MiniPill(icon: Icons.calendar_month, text: 'Tháng 6'),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kHomeGrid.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.92,
          ),
          itemBuilder: (context, index) {
            final item = kHomeGrid[index];
            return wrap(
              radius: 22,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item.icon, color: item.color, size: 28),
                  const SizedBox(height: 8),
                  Text(
                    item.label,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 18),
        _TitleBlock(
          title: 'Giao dịch gần đây',
          subtitle: '3 giao dịch mới nhất',
        ),
        const SizedBox(height: 12),
        for (final item in kStatsList.take(3)) ...[
          wrap(child: _ListRow(item: item)),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class SettingsContent extends StatelessWidget {
  const SettingsContent({super.key, required this.wrap});

  final GlassWrap wrap;

  @override
  Widget build(BuildContext context) {
    return _ContentScroll(
      children: [
        wrap(
          radius: 28,
          child: Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xFF4ECDC4),
                child: Text('A', style: TextStyle(fontWeight: FontWeight.w900)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nguyễn Văn A',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      'Premium wallet · active',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final item in kSettingsList) ...[
          wrap(
            child: _ListRow(item: item, trailing: Icons.chevron_right),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _ContentScroll extends StatelessWidget {
  const _ContentScroll({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 118),
      children: children,
    );
  }
}

class _TitleBlock extends StatelessWidget {
  const _TitleBlock({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ListRow extends StatelessWidget {
  const _ListRow({required this.item, this.trailing});

  final MockListItem item;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: item.iconColor.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(item.icon, color: item.iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                item.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.68)),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          Icon(trailing, color: Colors.white.withValues(alpha: 0.7)),
        ],
      ],
    );
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
