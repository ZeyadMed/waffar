import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/theme/text_styles.dart';

class ProfileSocialMediaWidget extends StatelessWidget {
  const ProfileSocialMediaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final platforms = [
      (
        icon: FontAwesomeIcons.instagram,
        label: 'profile_instagram',
        color: const Color(0xFFE1306C),
      ),
      (
        icon: FontAwesomeIcons.tiktok,
        label: 'profile_tiktok',
        color: Colors.black,
      ),
      (
        icon: FontAwesomeIcons.youtube,
        label: 'profile_youtube',
        color: const Color(0xFFFF0000),
      ),
      (
        icon: FontAwesomeIcons.snapchat,
        label: 'profile_snapchat',
        color: const Color(0xFFFFFC00),
      ),
    ];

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
            text: 'profile_follow_us',
            style: TextStyles.blackBold16,
            textAlign: TextAlign.end,
          ),
          const Gap(12),
          ...platforms.map(
            (p) => Column(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FaIcon(p.icon, size: 20, color: p.color),
                        const Gap(10),
                        LocalizedLabel(
                          text: p.label,
                          style: TextStyles.darkBold14,
                        ),
                      ],
                    ),
                  ),
                ),
                const Gap(8),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
