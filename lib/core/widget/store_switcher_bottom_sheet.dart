import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/widget/store_option_card.dart';

class StoreSwitcherBottomSheet extends StatefulWidget {
  const StoreSwitcherBottomSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const StoreSwitcherBottomSheet(),
    );
  }

  @override
  State<StoreSwitcherBottomSheet> createState() =>
      _StoreSwitcherBottomSheetState();
}

class _StoreSwitcherBottomSheetState extends State<StoreSwitcherBottomSheet> {
  int _selectedStoreIndex = 0; // 0 for UAE, 1 for KSA

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Center(
                child: LocalizedLabel(
                  text: 'store_switcher_title',
                  style: TextStyles.blackBold16,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close, color: AppColors.primaryColor),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Gap(20),
          StoreOptionCard(
            index: 0,
            title: 'store_uae'.tr(),
            isSelected: _selectedStoreIndex == 0,
            features: [
              'store_uae_feature1'.tr(),
              'store_uae_feature2'.tr(),
              'store_uae_feature3'.tr(),
            ],
            onTap: () => setState(() => _selectedStoreIndex = 0),
          ),
          const Gap(15),
          StoreOptionCard(
            index: 1,
            title: 'store_ksa'.tr(),
            isSelected: _selectedStoreIndex == 1,
            features: [
              'store_ksa_feature1'.tr(),
              'store_ksa_feature2'.tr(),
              'store_ksa_feature3'.tr(),
            ],
            onTap: () => setState(() => _selectedStoreIndex = 1),
          ),
          const Gap(30),
        ],
      ),
    );
  }
}

