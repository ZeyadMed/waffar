import 'package:flutter/material.dart';
import 'package:waffar/core/style/app_colors.dart';

class EditProfileAvatarWidget extends StatelessWidget {
  const EditProfileAvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        CircleAvatar(
          radius: 45,
          backgroundColor: AppColors.primaryColor.withValues(alpha: 0.15),
          child: const Icon(
            Icons.person,
            size: 55,
            color: AppColors.primaryColor,
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            color: AppColors.primaryColor,
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(5),
          child: const Icon(Icons.edit, size: 14, color: Colors.white),
        ),
      ],
    );
  }
}
