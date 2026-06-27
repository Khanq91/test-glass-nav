# Flutter Liquid Glass Comparison App — Implementation Plan

> **Mục tiêu:** So sánh trực quan 3 Flutter package liquid glass trên cùng một ứng dụng,
> thông qua bottom navigation bar 3 tab với mockdata phong phú để đánh giá khả năng render.

---

## 1. Tổng quan dự án

### 1.1 Packages so sánh

| Package | Version | Đặc điểm |
|---|---|---|
| `oc_liquid_glass` | `^0.2.0` | GPU shader droplet style, max 4 shapes/group, Impeller only |
| `liquid_glass_renderer` | `^0.2.0-dev.4` | Raw renderer, max 16 shapes/group, Impeller only, pre-release |
| `liquid_glass_widgets` | `^0.9.6` | High-level UI kit build on top của `liquid_glass_renderer`, cross-platform fallback |

### 1.2 Yêu cầu môi trường

- Flutter SDK: `>=3.22.0`
- Dart SDK: `>=3.4.0`
- **Impeller engine bắt buộc** cho `oc_liquid_glass` và `liquid_glass_renderer` (mặc định trên Android Vulkan và iOS Metal từ Flutter 3.16+)
- Test device: Android thật (không dùng emulator — emulator có upside-down bug với `oc_liquid_glass`)

---

## 2. Luồng ứng dụng

```
Screen1 (Launcher)
│
├──► Screen2: OC Liquid Glass Demo     [oc_liquid_glass]
│         └── BottomNav: Thống kê | Trang chủ | Cài đặt
│
├──► Screen3: Renderer Demo            [liquid_glass_renderer]
│         └── BottomNav: Thống kê | Trang chủ | Cài đặt
│
└──► Screen4: Widgets Demo             [liquid_glass_widgets]
          └── BottomNav: Thống kê | Trang chủ | Cài đặt
```

- Screen2/3/4 **hoàn toàn độc lập**, không chia sẻ state hay widget.
- Navigate từ Screen1 sang Screen2/3/4: dùng `Navigator.push` với page transition animation.
- Mỗi Screen2/3/4 có nút back về Screen1.

---

## 3. Cấu trúc thư mục

```
lib/
├── main.dart                          # Entry point, khởi tạo liquid_glass_widgets
│
├── screens/
│   └── launcher_screen.dart           # Screen1: 3 nút điều hướng
│
├── package_oc/                        # oc_liquid_glass demo
│   ├── oc_shell.dart                  # Shell với OC bottom nav + page switching
│   ├── oc_bottom_nav.dart             # Custom bottom nav dùng OCLiquidGlass
│   └── pages/
│       ├── oc_stats_page.dart         # Trang Thống kê
│       ├── oc_home_page.dart          # Trang chủ
│       └── oc_settings_page.dart      # Cài đặt
│
├── package_renderer/                  # liquid_glass_renderer demo
│   ├── renderer_shell.dart            # Shell với Renderer bottom nav
│   ├── renderer_bottom_nav.dart       # Custom bottom nav dùng LiquidGlass
│   └── pages/
│       ├── renderer_stats_page.dart
│       ├── renderer_home_page.dart
│       └── renderer_settings_page.dart
│
├── package_widgets/                   # liquid_glass_widgets demo
│   ├── widgets_shell.dart             # Shell dùng GlassBottomBar có sẵn
│   └── pages/
│       ├── widgets_stats_page.dart
│       ├── widgets_home_page.dart
│       └── widgets_settings_page.dart
│
└── shared/
    ├── mock_data.dart                 # Toàn bộ mock data dùng chung
    ├── mock_list_item.dart            # Model cho list items
    ├── mock_grid_item.dart            # Model cho grid items
    └── page_content.dart              # Shared content widgets (không phụ thuộc package)
```

---

## 4. pubspec.yaml

```yaml
name: liquid_glass_comparison
description: Compare oc_liquid_glass vs liquid_glass_renderer vs liquid_glass_widgets
version: 1.0.0+1

environment:
  sdk: '>=3.4.0 <4.0.0'
  flutter: '>=3.22.0'

dependencies:
  flutter:
    sdk: flutter
  oc_liquid_glass: ^0.2.0
  liquid_glass_renderer: ^0.2.0-dev.4
  liquid_glass_widgets: ^0.9.6

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/images/
```

> ⚠️ `liquid_glass_renderer` là pre-release — cần thêm `--no-sound-null-safety` nếu conflict,
> hoặc resolve bằng `dependency_overrides` nếu `liquid_glass_widgets` pin version khác.

---

## 5. Mock Data

### 5.1 Định nghĩa model

```dart
// shared/mock_data.dart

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
```

### 5.2 Dữ liệu mock (dùng chung cho cả 3 package)

```dart
// Dành cho trang Thống kê (Stats) — dạng List
const List<MockListItem> kStatsList = [
  MockListItem(icon: Icons.trending_up,    title: 'Doanh thu tháng 6', subtitle: '₫12,400,000', iconColor: Color(0xFF4CAF50)),
  MockListItem(icon: Icons.trending_down,  title: 'Chi phí tháng 6',   subtitle: '₫8,200,000',  iconColor: Color(0xFFF44336)),
  MockListItem(icon: Icons.account_balance,title: 'Số dư ví',          subtitle: '₫4,200,000',  iconColor: Color(0xFF2196F3)),
  MockListItem(icon: Icons.savings,        title: 'Tiết kiệm',         subtitle: '₫1,500,000',  iconColor: Color(0xFF9C27B0)),
  MockListItem(icon: Icons.credit_card,    title: 'Thẻ tín dụng',     subtitle: '₫2,000,000',  iconColor: Color(0xFFFF9800)),
  MockListItem(icon: Icons.receipt_long,   title: 'Hóa đơn pending',  subtitle: '3 hóa đơn',   iconColor: Color(0xFF607D8B)),
  MockListItem(icon: Icons.pie_chart,      title: 'Ăn uống',          subtitle: '35% chi tiêu', iconColor: Color(0xFFE91E63)),
  MockListItem(icon: Icons.directions_car, title: 'Di chuyển',        subtitle: '18% chi tiêu', iconColor: Color(0xFF00BCD4)),
];

// Dành cho trang Trang chủ (Home) — dạng Grid 4x4
const List<MockGridItem> kHomeGrid = [
  MockGridItem(icon: Icons.wallet,         label: 'Ví tiền',    color: Color(0xFF5C6BC0)),
  MockGridItem(icon: Icons.swap_horiz,     label: 'Chuyển',     color: Color(0xFF26A69A)),
  MockGridItem(icon: Icons.qr_code_scanner,label: 'QR Pay',     color: Color(0xFFEF5350)),
  MockGridItem(icon: Icons.history,        label: 'Lịch sử',    color: Color(0xFFAB47BC)),
  MockGridItem(icon: Icons.analytics,      label: 'Phân tích',  color: Color(0xFF42A5F5)),
  MockGridItem(icon: Icons.notifications,  label: 'Thông báo',  color: Color(0xFFFF7043)),
  MockGridItem(icon: Icons.star,           label: 'Yêu thích',  color: Color(0xFFFFCA28)),
  MockGridItem(icon: Icons.account_circle, label: 'Tài khoản',  color: Color(0xFF66BB6A)),
  MockGridItem(icon: Icons.card_giftcard,  label: 'Voucher',    color: Color(0xFFEC407A)),
  MockGridItem(icon: Icons.local_offer,    label: 'Ưu đãi',     color: Color(0xFF29B6F6)),
  MockGridItem(icon: Icons.home,           label: 'Nhà ở',      color: Color(0xFF8D6E63)),
  MockGridItem(icon: Icons.restaurant,     label: 'Ẩm thực',    color: Color(0xFFFF8A65)),
  MockGridItem(icon: Icons.flight,         label: 'Du lịch',    color: Color(0xFF26C6DA)),
  MockGridItem(icon: Icons.school,         label: 'Giáo dục',   color: Color(0xFF7E57C2)),
  MockGridItem(icon: Icons.health_and_safety, label: 'Sức khỏe', color: Color(0xFF66BB6A)),
  MockGridItem(icon: Icons.more_horiz,     label: 'Khác',       color: Color(0xFF78909C)),
];

// Dành cho trang Cài đặt (Settings) — dạng List với section
const List<MockListItem> kSettingsList = [
  MockListItem(icon: Icons.person,            title: 'Hồ sơ cá nhân',    subtitle: 'Nguyễn Văn A',         iconColor: Color(0xFF5C6BC0)),
  MockListItem(icon: Icons.security,          title: 'Bảo mật',          subtitle: 'PIN, Face ID, 2FA',    iconColor: Color(0xFF4CAF50)),
  MockListItem(icon: Icons.notifications,     title: 'Thông báo',        subtitle: 'Đang bật',             iconColor: Color(0xFFFF9800)),
  MockListItem(icon: Icons.language,          title: 'Ngôn ngữ',         subtitle: 'Tiếng Việt',           iconColor: Color(0xFF03A9F4)),
  MockListItem(icon: Icons.dark_mode,         title: 'Giao diện',        subtitle: 'Tối',                  iconColor: Color(0xFF9C27B0)),
  MockListItem(icon: Icons.backup,            title: 'Sao lưu dữ liệu',  subtitle: 'Lần cuối: hôm nay',   iconColor: Color(0xFF009688)),
  MockListItem(icon: Icons.cloud_sync,        title: 'Đồng bộ',          subtitle: 'Google Drive',         iconColor: Color(0xFF2196F3)),
  MockListItem(icon: Icons.info_outline,      title: 'Về ứng dụng',      subtitle: 'v1.0.0',               iconColor: Color(0xFF607D8B)),
];
```

---

## 6. Nội dung từng Page (dùng chung logic, khác package)

### 6.1 Stats Page — layout

```
┌─────────────────────────────────────┐
│  Header: "Thống kê tháng 6"         │
│  Sub: "Tổng quan tài chính"         │
├─────────────────────────────────────┤
│  Summary Cards (2 col):             │
│  [Thu nhập: 12.4M] [Chi tiêu: 8.2M]│
├─────────────────────────────────────┤
│  ListView (kStatsList):             │
│  • Icon + Title + Subtitle          │
│  • 8 items, scrollable              │
│  • Mỗi item là 1 glass card         │
└─────────────────────────────────────┘
```

### 6.2 Home Page — layout

```
┌─────────────────────────────────────┐
│  Hero banner: gradient + text       │
│  "Số dư: ₫4,200,000"               │
├─────────────────────────────────────┤
│  GridView 4 col x 4 row:           │
│  [Icon + Label] x 16 items         │
│  Mỗi cell là 1 glass card          │
├─────────────────────────────────────┤
│  Recent Transactions (3 items):     │
│  Icon + Name + Amount              │
└─────────────────────────────────────┘
```

### 6.3 Settings Page — layout

```
┌─────────────────────────────────────┐
│  Avatar + Tên user (glass panel)    │
├─────────────────────────────────────┤
│  ListView (kSettingsList):          │
│  • Icon + Title + Subtitle          │
│  • Trailing arrow icon              │
│  • 8 items, glass card             │
└─────────────────────────────────────┘
```

---

## 7. Implementation: từng package

### 7.1 Screen 1 — Launcher

```dart
// screens/launcher_screen.dart
// Background: gradient tím/xanh đậm với animated blobs để thấy rõ glass effect
// 3 nút lớn, mỗi nút:
//   - Icon đại diện package
//   - Tên package
//   - Mô tả ngắn 1 dòng
//   - Màu accent khác nhau

class LauncherScreen extends StatelessWidget {
  // Navigator.push(context, MaterialPageRoute(...)) cho mỗi package
  // Dùng PageRouteBuilder với FadeTransition hoặc SlideTransition
}
```

**Background của Launcher:** animated gradient blobs (Container với AnimationController) — đây là background "thật" để thấy glass effect ngay từ màn hình chọn. Không dùng màu solid.

---

### 7.2 Screen 2 — `oc_liquid_glass`

#### oc_shell.dart

```dart
// State quản lý: currentIndex (0/1/2)
// Layout:
//   Stack(
//     children: [
//       AnimatedBackground(),           // Background luôn hiển thị phía sau
//       IndexedStack(                   // Giữ state các page
//         index: currentIndex,
//         children: [StatsPage, HomePage, SettingsPage],
//       ),
//       Positioned(
//         bottom: 0,
//         child: OcBottomNav(currentIndex, onTap),
//       ),
//     ],
//   )
```

#### oc_bottom_nav.dart

```dart
// OCLiquidGlassGroup(
//   settings: OCLiquidGlassSettings(
//     refractStrength: -0.06,
//     blurRadius: 2.0,
//     specStrength: 4.0,
//     blendPx: 20.0,
//   ),
//   child: Stack(
//     children: [
//       // 3 OCLiquidGlass shapes — nằm trong giới hạn 4 shapes/group
//       OCLiquidGlass(/* tab Thống kê */),
//       OCLiquidGlass(/* tab Trang chủ */),
//       OCLiquidGlass(/* tab Cài đặt */),
//     ],
//   ),
// )
//
// Selected tab: scale up animation (AnimatedScale)
// Transition giữa tabs: AnimatedSwitcher với FadeTransition
```

**Giới hạn đã biết:** Max 4 shapes/group → 3 tab là an toàn.

---

### 7.3 Screen 3 — `liquid_glass_renderer`

#### renderer_shell.dart

```dart
// Layout tương tự OC shell:
//   Stack(
//     children: [
//       AnimatedBackground(),
//       LiquidGlassLayer(              // BẮT BUỘC — bao ngoài toàn bộ glass content
//         child: Stack(
//           children: [
//             IndexedStack(...),       // Pages
//             Positioned(
//               bottom: 0,
//               child: RendererBottomNav(),
//             ),
//           ],
//         ),
//       ),
//     ],
//   )
```

#### renderer_bottom_nav.dart

```dart
// LiquidGlassBlendGroup(              // Blend 3 shapes thành 1 khối liquid
//   children: [
//     LiquidGlass.grouped(
//       shape: LiquidRoundedSuperellipse(borderRadius: 20),
//       child: _TabItem(icon: Icons.bar_chart, label: 'Thống kê'),
//     ),
//     LiquidGlass.grouped(
//       shape: LiquidRoundedSuperellipse(borderRadius: 20),
//       child: _TabItem(icon: Icons.home, label: 'Trang chủ'),
//     ),
//     LiquidGlass.grouped(
//       shape: LiquidRoundedSuperellipse(borderRadius: 20),
//       child: _TabItem(icon: Icons.settings, label: 'Cài đặt'),
//     ),
//   ],
// )
//
// Selected tab animation:
//   LiquidStretch — squash/stretch khi tap (đây là điểm nhấn của package này)
//   AnimatedSize cho selected tab mở rộng ra
```

**Lưu ý quan trọng:**
- Không dùng `Glassify` (experimental, artifact nhiều)
- Dùng `FakeGlass` cho list items ở pages (giảm GPU load, tập trung GPU cho bottom nav)
- Cẩn thận memory spike khi animate — giới hạn animation đồng thời

---

### 7.4 Screen 4 — `liquid_glass_widgets`

#### widgets_shell.dart

```dart
// Setup bắt buộc trong main.dart:
//   await LiquidGlassWidgets.initialize();
//   runApp(LiquidGlassWidgets.wrap(MyApp(), adaptiveQuality: true));
//
// Scaffold với GlassBottomBar có sẵn:
//   GlassScaffold(                     // Tự handle backdrop isolation
//     bottomBar: GlassBottomBar(
//       tabs: [
//         GlassBottomBarTab(label: 'Thống kê', icon: Icon(Icons.bar_chart)),
//         GlassBottomBarTab(label: 'Trang chủ', icon: Icon(Icons.home)),
//         GlassBottomBarTab(label: 'Cài đặt',   icon: Icon(Icons.settings)),
//       ],
//       selectedIndex: currentIndex,
//       onTabSelected: (i) => setState(() => currentIndex = i),
//     ),
//     body: IndexedStack(...),
//   )
//
// Pages dùng GlassCard, GlassListTile, GlassPanel, GlassContainer
// để showcase toàn bộ widget library
```

**Điểm mạnh package này:** Morphing transition giữa tabs, content-aware brightness, accessibility built-in.

---

## 8. Page Content — Shared Logic

Mỗi page (Stats/Home/Settings) được implement **3 lần** (một per package), nhưng layout và data giống hệt nhau. Chỉ khác phần container widget:

| | `oc_liquid_glass` | `liquid_glass_renderer` | `liquid_glass_widgets` |
|---|---|---|---|
| Card item | `OCLiquidGlass` | `FakeGlass` (perf) hoặc `LiquidGlass` | `GlassCard` |
| List tile | `OCLiquidGlass` wrapped | `FakeGlass` | `GlassListTile` |
| Panel | `OCLiquidGlass` (large shape) | `LiquidGlass` | `GlassPanel` |

### Background (AnimatedBackground)

**Quan trọng:** Glass effect chỉ thấy rõ khi có background phong phú phía sau.

```dart
// shared/animated_background.dart
// Dùng AnimationController với:
//   - Gradient mesh animation (4 màu xoay vòng)
//   - Floating circles (Positioned + AnimatedAlign)
//   - Blur overlay nhẹ ở trên
// Màu sắc: tím, xanh dương, hồng, cam — tương phản cao để glass visible
// Tốc độ: chậm (8-12 giây/cycle) để không distract
```

---

## 9. Navigation & Transitions

### 9.1 Screen1 → Screen2/3/4

```dart
// PageRouteBuilder với custom transition:
Navigator.push(
  context,
  PageRouteBuilder(
    pageBuilder: (_, animation, __) => Screen2(),
    transitionsBuilder: (_, animation, __, child) {
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.05),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        ),
      );
    },
    transitionDuration: const Duration(milliseconds: 400),
  ),
);
```

### 9.2 Tab switching trong mỗi Screen

```dart
// Dùng AnimatedSwitcher wrap quanh page content:
AnimatedSwitcher(
  duration: const Duration(milliseconds: 300),
  transitionBuilder: (child, animation) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.05, 0),  // slide nhẹ từ phải
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  },
  child: KeyedSubtree(
    key: ValueKey(currentIndex),
    child: pages[currentIndex],
  ),
)
```

> ⚠️ Với `liquid_glass_renderer`: tránh dùng `AnimatedSwitcher` lồng bên trong `LiquidGlassLayer` phức tạp — có thể trigger memory spike. Test kỹ trên device thật.

---

## 10. Checklist tổng hợp (theo thứ tự implement)

### Phase 1: Setup project

- [ ] Tạo Flutter project mới
- [ ] Thêm 3 packages vào `pubspec.yaml`
- [ ] Resolve conflicts (nếu `liquid_glass_widgets` và `liquid_glass_renderer` pin khác version)
- [ ] Tạo `assets/images/` folder với 4-6 ảnh sample (gradient abstracts)
- [ ] Setup `main.dart` với `LiquidGlassWidgets.initialize()` + `wrap()`
- [ ] Verify Impeller đang active: `flutter run --enable-impeller` (Android) hoặc mặc định iOS

### Phase 2: Shared layer

- [ ] `shared/mock_data.dart` — toàn bộ models và data
- [ ] `shared/animated_background.dart` — background dùng chung
- [ ] Test AnimatedBackground standalone trước

### Phase 3: Screen1 (Launcher)

- [ ] Layout 3 nút với gradient cards
- [ ] Navigation push với custom transition
- [ ] Test navigation flow cơ bản

### Phase 4: Screen2 (oc_liquid_glass)

- [ ] `oc_bottom_nav.dart` với OCLiquidGlassGroup + 3 shapes
- [ ] `oc_shell.dart` với Stack layout
- [ ] `oc_stats_page.dart` — list items
- [ ] `oc_home_page.dart` — grid 4x4
- [ ] `oc_settings_page.dart` — settings list
- [ ] Test trên device thật, verify không có upside-down bug
- [ ] Adjust shader params (refractStrength, blurRadius, specStrength)

### Phase 5: Screen3 (liquid_glass_renderer)

- [ ] `renderer_bottom_nav.dart` với LiquidGlassBlendGroup
- [ ] `renderer_shell.dart` với LiquidGlassLayer
- [ ] Implement 3 pages với FakeGlass cho list items
- [ ] Thêm LiquidStretch animation trên selected tab
- [ ] Test memory — monitor bằng Flutter DevTools
- [ ] Nếu memory spike quá cao: fallback FakeGlass toàn bộ bottom nav

### Phase 6: Screen4 (liquid_glass_widgets)

- [ ] `widgets_shell.dart` với GlassScaffold + GlassBottomBar
- [ ] Implement 3 pages dùng GlassCard, GlassListTile, GlassPanel
- [ ] Kiểm tra GlassBackdropScope (cần thêm per screen để tránh ghost artifacts)
- [ ] Test adaptive quality (minimal/standard/premium)

### Phase 7: Polish

- [ ] Đảm bảo page transition nhất quán cả 3 screen
- [ ] Kiểm tra performance trên device tầm trung (không chỉ flagship)
- [ ] Ghi chú quan sát: FPS, visual fidelity, ease of implementation

---

## 11. Những điểm cần chú ý khi implement

### Impeller confirmation

```dart
// Thêm vào main() để verify:
import 'package:flutter/foundation.dart';
if (kDebugMode) {
  debugPrint('Impeller: ${bool.fromEnvironment('dart.vm.product')}');
}
// Hoặc check qua: flutter run --verbose | grep impeller
```

### Conflict giữa liquid_glass_renderer và liquid_glass_widgets

`liquid_glass_widgets` depends on `liquid_glass_renderer`. Nếu version conflict:

```yaml
dependency_overrides:
  liquid_glass_renderer: ^0.2.0-dev.4
```

### Background là bắt buộc

Không có background phong phú → glass effect = transparent rectangle. Phải có:
- Gradient màu sắc rõ ràng
- Hình ảnh / shapes phía sau
- Animated content (càng dynamic càng rõ glass effect)

### Không dùng `const` cho widget có glass effect

Glass effect cần rebuild để capture background — `const` constructor có thể làm widget không capture đúng background state.

---

## 12. Mục tiêu so sánh sau khi implement

| Tiêu chí đánh giá | Cách đo |
|---|---|
| Visual fidelity (giống Apple) | Quan sát trực tiếp, chụp screenshot so sánh |
| Performance | Flutter DevTools → Frame chart, Memory |
| Ease of use | Số dòng code để đạt same effect |
| Animation quality | Độ mượt tab switching, transition |
| Customization | Dễ thay đổi màu, blur, shape không |
| Limitations gặp thực tế | Log lại trong quá trình implement |
```
