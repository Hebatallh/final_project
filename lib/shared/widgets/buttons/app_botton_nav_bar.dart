// // lib/shared/widgets/app_bottom_nav_bar.dart

// import 'package:flutter/material.dart';
// import '../../../core/theme/app_colors.dart';

// class AppBottomNavBar extends StatelessWidget {
//   final int currentIndex;

//   // أفضل من Function(int)
//   final ValueChanged<int> onTap;

//   // نخلي العناصر dynamic بدل static
//   final List<BottomNavigationBarItem> items;

//   // ألوان قابلة للتخصيص
//   final Color? selectedColor;
//   final Color? unselectedColor;

//   // تحكم في إظهار النصوص
//   final bool showLabels;

//   const AppBottomNavBar({
//     super.key,
//     required this.currentIndex,
//     required this.onTap,
//     required this.items,
//     this.selectedColor,
//     this.unselectedColor,
//     this.showLabels = true,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return BottomNavigationBar(
//       currentIndex: currentIndex,
//       onTap: onTap,
//       type: BottomNavigationBarType.fixed,

//       // ألوان مرنة
//       selectedItemColor: selectedColor ?? AppColors.primaryBlue,
//       unselectedItemColor: unselectedColor ?? AppColors.mediumGray,

//       // تحكم في النصوص
//       showSelectedLabels: showLabels,
//       showUnselectedLabels: showLabels,

//       // تحسين الـ icon style
//       selectedIconTheme: const IconThemeData(size: 26),
//       unselectedIconTheme: const IconThemeData(size: 22),

//       items: items,
//     );
//   }
// }
