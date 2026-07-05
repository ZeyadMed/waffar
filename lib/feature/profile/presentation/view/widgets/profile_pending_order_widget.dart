import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';

class ProfilePendingOrderWidget extends StatelessWidget {
  const ProfilePendingOrderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          LocalizedLabel(
            text: 'profile_pending_order_question',
            style: TextStyles.darkBold14,
            textAlign: TextAlign.end,
          ),
          const Gap(10),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LocalizedLabel(
                    text: 'profile_track_order',
                    style: TextStyles.darkBold14.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const Gap(6),
                  const Icon(
                    Icons.local_shipping_outlined,
                    color: AppColors.primaryColor,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
