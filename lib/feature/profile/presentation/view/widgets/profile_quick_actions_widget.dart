import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';

class ProfileQuickActionsWidget extends StatelessWidget {
  const ProfileQuickActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = [
      [
        (icon: Icons.folder_open_outlined, label: 'profile_my_orders'),
        (icon: Icons.location_on_outlined, label: 'profile_track_order'),
      ],
      [
        (icon: Icons.access_time_outlined, label: 'profile_recently_viewed'),
        (icon: Icons.favorite_outline, label: 'profile_wishlist'),
      ],
    ];

    return Column(
      children: rows
          .map(
            (row) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: IntrinsicHeight(
                child: Row(
                  children: row
                      .map(
                        (action) => Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: action == row.last ? 0 : 5,
                              right: action == row.first ? 0 : 5,
                            ),
                            child: ProfileActionTile(
                              icon: action.icon,
                              label: action.label,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class ProfileActionTile extends StatelessWidget {
  final IconData icon;
  final String label;

  const ProfileActionTile({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18, color: AppColors.primaryColor),
                  const Gap(3),
                  Flexible(
                    child: LocalizedLabel(
                      text: label,
                      style: TextStyles.darkBold14,
                      maxLines: 1,
                      fontSize: 10,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
