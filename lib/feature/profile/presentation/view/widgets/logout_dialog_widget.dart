import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';

class LogoutDialogWidget {
  static Future<void> show(BuildContext context, {VoidCallback? onConfirm}) {
    return showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'logout_title'.tr(),
          style: TextStyles.blackBold16,
          textAlign: TextAlign.center,
        ),
        content: Text(
          'logout_confirm_message'.tr(),
          style: TextStyles.darkRegular14,
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'logout_cancel'.tr(),
              style: TextStyles.darkRegular14.copyWith(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              onConfirm?.call();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'logout_confirm'.tr(),
              style: TextStyles.whiteBold15,
            ),
          ),
        ],
      ),
    );
  }
}
