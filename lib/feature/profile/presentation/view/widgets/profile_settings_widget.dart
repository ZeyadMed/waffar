import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';

void showProfileLanguagePicker(BuildContext context) {
  final isArabic = context.locale.languageCode == 'ar';
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetCtx) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: Text('profile_language_arabic'.tr()),
            trailing: isArabic
                ? const Icon(Icons.check, color: AppColors.primaryColor)
                : null,
            onTap: () {
              Navigator.pop(sheetCtx);
              context.setLocale(const Locale('ar'));
            },
          ),
          ListTile(
            title: Text('profile_language_english'.tr()),
            trailing: !isArabic
                ? const Icon(Icons.check, color: AppColors.primaryColor)
                : null,
            onTap: () {
              Navigator.pop(sheetCtx);
              context.setLocale(const Locale('en'));
            },
          ),
        ],
      ),
    ),
  );
}

class ProfileSettingsDropdownRow extends StatelessWidget {
  final String flag;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const ProfileSettingsDropdownRow({
    super.key,
    required this.flag,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            Icons.keyboard_arrow_down,
            color: Colors.grey,
            size: 20,
          ),
          Row(
            children: [
              LocalizedLabel(text: value, style: TextStyles.darkRegular14),
              const Gap(6),
              Text(flag, style: const TextStyle(fontSize: 16)),
            ],
          ),
          LocalizedLabel(
            text: label,
            style: TextStyles.darkBold14.copyWith(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class ProfileSettingsWidget extends StatelessWidget {
  const ProfileSettingsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          LocalizedLabel(
            text: 'profile_settings',
            style: TextStyles.blackBold16,
          ),
          const Gap(8),
          ProfileSettingsDropdownRow(
            flag: '🌐',
            label: 'profile_language',
            value: isArabic ? 'profile_language_arabic' : 'profile_language_english',
            onTap: () => showProfileLanguagePicker(context),
          ),
          const Divider(height: 16, thickness: 0.4),
          const ProfileSettingsDropdownRow(
            flag: '🇦🇪',
            label: 'profile_currency',
            value: 'profile_currency_aed',
          ),
        ],
      ),
    );
  }
}
