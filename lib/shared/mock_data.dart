import 'package:flutter/material.dart';

class MockListItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconColor;

  const MockListItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconColor,
  });
}

class MockGridItem {
  final IconData icon;
  final String label;
  final Color color;

  const MockGridItem({
    required this.icon,
    required this.label,
    required this.color,
  });
}

const kStatsList = <MockListItem>[
  MockListItem(
    icon: Icons.trending_up,
    title: 'Doanh thu tháng 6',
    subtitle: '12,400,000 VND',
    iconColor: Color(0xFF4CAF50),
  ),
  MockListItem(
    icon: Icons.trending_down,
    title: 'Chi phí tháng 6',
    subtitle: '8,200,000 VND',
    iconColor: Color(0xFFF44336),
  ),
  MockListItem(
    icon: Icons.account_balance,
    title: 'Số dư ví',
    subtitle: '4,200,000 VND',
    iconColor: Color(0xFF2196F3),
  ),
  MockListItem(
    icon: Icons.savings,
    title: 'Tiết kiệm',
    subtitle: '1,500,000 VND',
    iconColor: Color(0xFF9C27B0),
  ),
  MockListItem(
    icon: Icons.credit_card,
    title: 'Thẻ tín dụng',
    subtitle: '2,000,000 VND',
    iconColor: Color(0xFFFF9800),
  ),
  MockListItem(
    icon: Icons.receipt_long,
    title: 'Hóa đơn pending',
    subtitle: '3 hóa đơn',
    iconColor: Color(0xFF607D8B),
  ),
  MockListItem(
    icon: Icons.pie_chart,
    title: 'Ăn uống',
    subtitle: '35% chi tiêu',
    iconColor: Color(0xFFE91E63),
  ),
  MockListItem(
    icon: Icons.directions_car,
    title: 'Di chuyển',
    subtitle: '18% chi tiêu',
    iconColor: Color(0xFF00BCD4),
  ),
];

const kHomeGrid = <MockGridItem>[
  MockGridItem(
    icon: Icons.account_balance_wallet,
    label: 'Ví tiền',
    color: Color(0xFF5C6BC0),
  ),
  MockGridItem(
    icon: Icons.swap_horiz,
    label: 'Chuyển',
    color: Color(0xFF26A69A),
  ),
  MockGridItem(
    icon: Icons.qr_code_scanner,
    label: 'QR Pay',
    color: Color(0xFFEF5350),
  ),
  MockGridItem(icon: Icons.history, label: 'Lịch sử', color: Color(0xFFAB47BC)),
  MockGridItem(
    icon: Icons.analytics,
    label: 'Phân tích',
    color: Color(0xFF42A5F5),
  ),
  MockGridItem(
    icon: Icons.notifications,
    label: 'Thông báo',
    color: Color(0xFFFF7043),
  ),
  MockGridItem(icon: Icons.star, label: 'Yêu thích', color: Color(0xFFFFCA28)),
  MockGridItem(
    icon: Icons.account_circle,
    label: 'Tài khoản',
    color: Color(0xFF66BB6A),
  ),
  MockGridItem(
    icon: Icons.card_giftcard,
    label: 'Voucher',
    color: Color(0xFFEC407A),
  ),
  MockGridItem(
    icon: Icons.local_offer,
    label: 'Ưu đãi',
    color: Color(0xFF29B6F6),
  ),
  MockGridItem(icon: Icons.home, label: 'Nhà ở', color: Color(0xFF8D6E63)),
  MockGridItem(
    icon: Icons.restaurant,
    label: 'Ẩm thực',
    color: Color(0xFFFF8A65),
  ),
  MockGridItem(icon: Icons.flight, label: 'Du lịch', color: Color(0xFF26C6DA)),
  MockGridItem(icon: Icons.school, label: 'Giáo dục', color: Color(0xFF7E57C2)),
  MockGridItem(
    icon: Icons.health_and_safety,
    label: 'Sức khỏe',
    color: Color(0xFF66BB6A),
  ),
  MockGridItem(icon: Icons.more_horiz, label: 'Khác', color: Color(0xFF78909C)),
];

const kSettingsList = <MockListItem>[
  MockListItem(
    icon: Icons.person,
    title: 'Hồ sơ cá nhân',
    subtitle: 'Nguyễn Văn A',
    iconColor: Color(0xFF5C6BC0),
  ),
  MockListItem(
    icon: Icons.security,
    title: 'Bảo mật',
    subtitle: 'PIN, Face ID, 2FA',
    iconColor: Color(0xFF4CAF50),
  ),
  MockListItem(
    icon: Icons.notifications,
    title: 'Thông báo',
    subtitle: 'Đang bật',
    iconColor: Color(0xFFFF9800),
  ),
  MockListItem(
    icon: Icons.language,
    title: 'Ngôn ngữ',
    subtitle: 'Tiếng Việt',
    iconColor: Color(0xFF03A9F4),
  ),
  MockListItem(
    icon: Icons.dark_mode,
    title: 'Giao diện',
    subtitle: 'Tối',
    iconColor: Color(0xFF9C27B0),
  ),
  MockListItem(
    icon: Icons.backup,
    title: 'Sao lưu dữ liệu',
    subtitle: 'Lần cuối: hôm nay',
    iconColor: Color(0xFF009688),
  ),
  MockListItem(
    icon: Icons.cloud_sync,
    title: 'Đồng bộ',
    subtitle: 'Google Drive',
    iconColor: Color(0xFF2196F3),
  ),
  MockListItem(
    icon: Icons.info_outline,
    title: 'Về ứng dụng',
    subtitle: 'v1.0.0',
    iconColor: Color(0xFF607D8B),
  ),
];
