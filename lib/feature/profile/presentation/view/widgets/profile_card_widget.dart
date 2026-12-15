import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/router/app_router.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/feature/profile/presentation/view/widgets/logout_dialog_widget.dart';

class ProfileCardWidget extends StatelessWidget {
  const ProfileCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkTextColor.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => LogoutDialogWidget.show(context),
                child: const Icon(
                  Icons.logout,
                  color: AppColors.primaryColor,
                  size: 24,
                ),
              ),
              GestureDetector(
                onTap: () => context.push(AppRouter.updateProfileScreen),
                child: const Icon(
                  Icons.edit_outlined,
                  color: AppColors.primaryColor,
                  size: 22,
                ),
              ),
            ],
          ),
          const Gap(8),
          CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.homeBGColor,
            child: const Icon(
              Icons.person,
              size: 50,
              color: AppColors.primaryColor,
            ),
          ),
          const Gap(12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.brandBgColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                Label(
                  text: 'Mohamed Fathy',
                  style: TextStyles.blackBold16,
                  textAlign: TextAlign.center,
                ),
                const Gap(4),
                Label(
                  text: 'mohamedfathy12@gmail.com',
                  style: TextStyles.darkRegular14,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
