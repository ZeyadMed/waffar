import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';

class StoreOptionCard extends StatelessWidget {
  final int index;
  final String title;
  final List<String> features;
  final bool isSelected;
  final VoidCallback onTap;

  const StoreOptionCard({
    super.key,
    required this.index,
    required this.title,
    required this.features,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryColor.withValues(alpha: 0.1)
              : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end, // Align to right (Arabic)
          children: [
            Row(
              children: [
                Icon(
                  isSelected ? Icons.check_box : Icons.check_box_outline_blank,
                  color: isSelected ? AppColors.primaryColor : Colors.grey,
                ),
                const Gap(10),
                Text(
                  title,
                  style: TextStyles.blackBold14.copyWith(
                    color: isSelected ? AppColors.primaryColor : Colors.black,
                  ),
                ),
              ],
            ),
            const Gap(10),
            ...features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 6.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check,
                      size: 14,
                      color: AppColors.primaryColor,
                    ),
                    const Gap(6),
                    Text(
                      feature,
                      style: TextStyles.blackRegular12.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
