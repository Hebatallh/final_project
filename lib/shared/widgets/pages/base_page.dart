import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

// استدعاء ملفات الـ Design Tokens المركزية والمحدثة
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_gradients.dart'; // مهم لتوحيد الخلفيات

abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  // MARK: - خصائص التحكم بالصفحة (Getters قابلة لإعادة التعيين في الصفحات الفرعية)
  String get screenTitle => '';
  bool get hasAppBar => false;
  bool get useBackgroundGradient => true;
  bool get useSafeArea => true;
  bool get usePageAnimation => true; // إضافة احترافية للتحكم بالأنيميشن عند الحاجة
  String get appTitle => 'SpineAI';

  // دالة بناء الخلفية المتدرجة الموحدة للهوية البصرية بدون تكرار الكود
  Widget _buildBackground(Widget child) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        // تم ربطه بملف الجرادينت المركزي ليعطيكِ التدرج الانسيابي الصحيح طبق الأصل
        gradient: AppGradients.authBackground, 
      ),
      child: child,
    );
  }

  // أنيميشن الدخول السينمائي الناعم لصفحات التطبيق
  Widget _buildPageAnimation(Widget child) {
    if (!usePageAnimation) return child;
    
    return child.animate()
        .slideX(
          begin: 0.12,
          end: 0,
          duration: 700.ms,
          curve: Curves.easeOutCubic,
        )
        .fadeIn(duration: 500.ms);
  }

  @override
  Widget build(BuildContext context) {
    // تحديد ما إذا كان المحتوى الداخلي يحتاج لحماية الـ SafeArea
    final content = useSafeArea
        ? SafeArea(child: buildBody(context))
        : buildBody(context);

    // تطبيق الأنيميشن على المحتوى فقط لتفادي اهتزاز الخلفية المتدرجة عند التحرك
    final animatedContent = _buildPageAnimation(content);

    return Scaffold(
      backgroundColor: useBackgroundGradient ? Colors.transparent : Theme.of(context).scaffoldBackgroundColor,

      appBar: hasAppBar
          ? AppBar(
              title: Text(
                screenTitle.isNotEmpty ? screenTitle : appTitle,
                style: AppTextStyles.instance.displaySmall.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onSurface),
            )
          : null,

      // تركيب الهيكل: تمديد الخلفية أولاً ثم وضع المحتوى المتحرك فوقها
      body: useBackgroundGradient
          ? _buildBackground(animatedContent)
          : animatedContent,
    );
  }

  // الدالة التجريدية الإجبارية التي ستقوم بكتابة محتوى الشاشات بداخلها
  Widget buildBody(BuildContext context);
}