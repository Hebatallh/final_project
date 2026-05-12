import 'package:flutter/material.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import 'package:finalproject/core/theme/app_colors.dart';
// import 'package:finalproject/shared/pages/login_page.dart';
// import 'page_login.dart'; // استورد صفحة الدخول هنا

class IntroPage extends BasePage {
  const IntroPage({super.key});

  @override
  String get screenTitle => "Posture AI";

  @override
  bool get hasAppBar => false;

  // 🔥 نفعّل خلفية الـ Rive (الضبابية) لتكون تحت الصورة
  @override
  bool get useAnimationBackground => true;

  @override
  Widget buildBody(BuildContext context) {
    // 1. نستخدم Stack لوضع المحتوى فوق الصورة
    return Stack(
      children: [
        // ----------------------------------------------------
        // 2. الطبقة الأولى: صورة الجسم الكبيرة (تملأ الخلفية)
        // ----------------------------------------------------
        Positioned(
          top:
              230, // 👈 قداش تبعد الصورة على الكلام اللي فوق (زيد الرقم باش تنزلها)
          bottom: 50, // 👈 قداش تبعد الصورة على النقاط والزر في الأسفل
          left:
              10, // 👈 قداش تبعد على الحافة اليسار (زيد الرقم باش تصغرها من الجناب)
          right: 10, // 👈 قداش تبعد على الحافة اليمين
          // ملاحظة: لما تعطي left و right كبير، الصورة حتصغر في العرض.
          // ولما تعطي top و bottom كبير، الصورة حتصغر في الطول.
          child: Image.asset(
            'assets/images/body_image2.png', // مسار صورتك
            // 🔥 أهم سطر: نستخدم contain لأننا حددنا المساحة بالـ Positioned،
            // والـ contain يخلي الصورة تصغر داخل المساحة هادي وتفرش على قدها من غير ما تتمطط.
            fit: BoxFit.contain,
            alignment: Alignment.center, // ممركزة داخل المساحة الجديدة
          ),
        ),

        // ----------------------------------------------------
        // 3. الطبقة الثانية: المحتوى (النصوص، النقاط، والزر)
        // ----------------------------------------------------
        Positioned.fill(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              child: Column(
                children: [
                  // --- النصوص في الأعلى ---
                  const SizedBox(height: 20),
                  const Text(
                    "Improve Your",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors
                          .black87, // لون غامق ليكون مقروءاً فوق الصورة البيضاء
                    ),
                  ),
                  const Text(
                    "Posture with AI",
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue, // اللون الأزرق من الثيم
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      "Unlock a healthier, more aligned you with advanced AI-powered posture analysis.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                        height: 1.4,
                      ),
                    ),
                  ),

                  // --- هذا الـ Spacer يدفع باقي المحتوى لأسفل الصورة ---
                  const Spacer(),

                  // --- النقاط الثلاث (Pagination Dots) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(isActive: true),
                      const SizedBox(width: 8),
                      _buildDot(isActive: false),
                      const SizedBox(width: 8),
                      _buildDot(isActive: false),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // --- الزر السفلي ---
                  AppButton(
                    text: "Start Your Journey",
                    onTap: () {
                      // Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginPage()));
                    },
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // دالة بناء النقاط (Dots)
  Widget _buildDot({required bool isActive}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryBlue : Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
