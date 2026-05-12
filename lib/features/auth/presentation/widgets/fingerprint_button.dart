import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';

class FingerprintButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String label; // أضفنا خيار تغيير النص

  const FingerprintButton({super.key, this.onTap, this.label = 'Fingerprint'});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      // يعطي تأثير الـ Ripple (النبضة) عند الضغط
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // تأثير "النبضة" البصرية خلف الأيقونة
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                Icons.fingerprint,
                color: AppColors.primaryBlue,
                size: 30,
              ),
            ),

            SizedBox(height: 8),

            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: Colors.white70, // لون أخف قليلاً ليعطي عمق للتصميم
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
