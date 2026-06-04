import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

class EmailVerificationPage extends StatefulWidget {
  final String? email; // لتمرير بريد المستخدم وعرضه في الرسالة

  const EmailVerificationPage({super.key,  this.email});

  @override
  State<EmailVerificationPage> createState() => _EmailVerificationPageState();
}

class _EmailVerificationPageState extends State<EmailVerificationPage> {
  // تعريف وحدات التحكم لحقول الإدخال الأربعة الخاصة برمز التأكيد (OTP)
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  // الانتقال التلقائي بين الحقول عند الكتابة أو الحذف
  void _onOtpChanged(String value, int index) {
    if (value.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bgColor = cs.surface;

    return Scaffold(
      backgroundColor: bgColor,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              bgColor,
              bgColor.withValues(alpha: 0.7),
              cs.surface,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                
                // 1. الأيقونة المتحركة (مغلف بريد مشع متناسق مع الشعار الأساسي)
                _buildAnimatedLogo(),
                const SizedBox(height: 35),
                
                // 2. نصوص العنوان ورسالة توجيه المستخدم مع بريده الإلكتروني
                _buildHeaderTexts(),
                const SizedBox(height: 40),
                
                // 3. الحقول الأربعة لـ OTP (تأثير دخول الشلال المتتابع صعوداً)
                _buildOtpFields(),
                const SizedBox(height: 40),
                
                // 4. زر التأكيد الرئيسي باللمسة الزجاجية ثلاثية الأبعاد والوهج السفلي
                _buildSubmitButton(),
                const SizedBox(height: 35),
                
                // 5. خيار إعادة إرسال الرمز للمستخدم
                _buildResendSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // MARK: - بناء الأجزاء البرمجية للواجهة (UI Components)

  Widget _buildAnimatedLogo() {
    final cs = Theme.of(context).colorScheme;
    final gradient = LinearGradient(
      colors: [cs.primary, const Color(0xFF00E5FF)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
    return Stack(
      alignment: Alignment.center,
      children: [
        // تأثير التوهج النبضي المستمر خلف الأيقونة
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.primary.withValues(alpha: 0.08),
          ),
        )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(
              begin: const Offset(0.95, 0.95),
              end: const Offset(1.12, 1.12),
              duration: const Duration(milliseconds: 3500),
              curve: Curves.easeInOut,
            ),
 // مربع الأيقونة المنحني بزاوية فخمة ودخول مركّب (صعود مع دوران خفيف)
        Container(
          width: 85,
          height: 85,
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: cs.primary.withValues(alpha: 0.25),
                blurRadius: 24,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: Center(
            child: Icon(
              Symbols.mark_email_unread, // أيقونة بريد غير مقروء/تحقق
              size: 40,
              color: cs.onPrimary,
            ),
          ),
        )
            .animate()
            .slideY(begin: 0.6, end: 0, duration: 850.ms, curve: Curves.easeOutBack)
            .rotate(begin: -0.4, end: 0, duration: 850.ms, curve: Curves.easeOutCubic)
            .fadeIn(duration: 600.ms),
      ],
    );
  }

  Widget _buildHeaderTexts() {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          "Verify Your Email",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            color: cs.onSurface,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: TextStyle(
                fontSize: 14,
                color: cs.onSurfaceVariant,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
              children: [
                const TextSpan(text: "We have sent a 4-digit verification code to\n"),
                TextSpan(
                  text: widget.email,
                  style: TextStyle(
                    color: cs.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    )
        .animate(delay: 200.ms)
        .slideY(begin: 0.3, end: 0, duration: 700.ms, curve: Curves.easeOut)
        .fadeIn(duration: 600.ms);
  }

  Widget _buildOtpFields() {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(4, (index) {
        return Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: cs.surfaceContainerLow.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: cs.outlineVariant,
              width: 1.5,
            ),
          ),
          child: Center(
            child: TextFormField(
              controller: _controllers[index],
              focusNode: _focusNodes[index],
              onChanged: (value) => _onOtpChanged(value, index),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: cs.onSurface,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                counterText: "",
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        )
            .animate(delay: (300 + (index * 100)).ms)
            .slideY(begin: 0.3, end: 0, duration: 600.ms, curve: Curves.easeOut)
            .fadeIn(duration: 500.ms);
      }),
    );
  }

  Widget _buildSubmitButton() {
    final cs = Theme.of(context).colorScheme;
    final gradient = LinearGradient(
      colors: [cs.primary, const Color(0xFF00E5FF)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: cs.onPrimary.withValues(alpha: 0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: cs.primary.withValues(alpha: 0.30),
            blurRadius: 24,
            spreadRadius: 0,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // طبقة الإضاءة الزجاجية العلوية (Glass Highlight)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      cs.onPrimary.withValues(alpha: 0.22),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // اللمعة ثلاثية الأبعاد الممتدة في الأعلى
            Positioned(
              top: -30,
              left: -20,
              right: -20,
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      cs.onPrimary.withValues(alpha: 0.15),
                      cs.onPrimary.withValues(alpha: 0.04),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // محتوى نص الزر والأيقونة المصاحبة له
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Verify Code',
                    style: TextStyle(
                      color: cs.onPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.check_circle_outline_rounded,
                    color: cs.onPrimary,
                    size: 20,
                  ),
                ],
              ),
            ),

            // تأثير الـ Ripple التفاعلي عند الضغط
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  splashColor: cs.onPrimary.withValues(alpha: 0.10),
                  highlightColor: cs.onPrimary.withValues(alpha: 0.05),
                  onTap: () {
                    // تجميع الرمز المدخل وإرساله للتأكيد
                    String otpCode = _controllers.map((e) => e.text).join();
                    print("Verification OTP Code: $otpCode");
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    )
        .animate(delay: 700.ms)
        .slideY(begin: 0.4, end: 0, duration: 700.ms, curve: Curves.easeOutBack)
        .fadeIn(duration: 500.ms);
  }

  Widget _buildResendSection() {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive the code? ",
          style: TextStyle(color: cs.onSurfaceVariant, fontSize: 14),
        ),
        GestureDetector(
          onTap: () {
            // كود إعادة إرسال الباسورد للبريد هنا
          },
          child: Text(
            "Resend",
            style: TextStyle(
              color: cs.primary,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ),
      ],
    ).animate(delay: 800.ms).fadeIn(duration: 500.ms);
  }
}