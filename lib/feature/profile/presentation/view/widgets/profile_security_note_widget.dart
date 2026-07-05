import 'package:flutter/material.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';

class ProfileSecurityNoteWidget extends StatelessWidget {
  const ProfileSecurityNoteWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Center(
        child: LocalizedLabel(
          text: 'profile_security_note',
          style: TextStyles.darkBold14.copyWith(color: AppColors.primaryColor),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
