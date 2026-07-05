import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/style/assets.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/widget/flexiable_image.dart';

class MyOrderCardWidget extends StatelessWidget {
  const MyOrderCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          _OrderHeader(),
          Divider(height: 16, thickness: 0.5, color: Colors.grey.shade300),
          _OrderProduct(),
          Gap(10),
          _OrderDetailsButton(),
        ],
      ),
    );
  }
}

class _OrderHeader extends StatelessWidget {
  const _OrderHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '#8966576987',
              style: TextStyles.blackBold14.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
            Text(
              '${'order_date_prefix'.tr()} 17 يونيو 2026',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
        const _OrderStatusChip(),
      ],
    );
  }
}

class _OrderStatusChip extends StatelessWidget {
  const _OrderStatusChip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xffFFEEEE),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xffC91B1B), width: .5),
      ),
      child: Text(
        'order_cancelled_status'.tr(),
        style: const TextStyle(
          color: Color(0xffC91B1B),
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _OrderProduct extends StatelessWidget {
  const _OrderProduct();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          FlexibleImage(
            source: Assets.assetsImagesIphone,
            width: 55,
            height: 65,
            fit: BoxFit.contain,
          ),
          const Gap(10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'prod_name_dummy'.tr(),
                  style: TextStyles.blackBold14,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
                const Gap(4),
                const Text(
                  'Green Lion Delado Pc Case',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderDetailsButton extends StatelessWidget {
  const _OrderDetailsButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.primaryColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(vertical: 10),
        ),
        child: LocalizedLabel(
          text: 'order_details_btn',
          style: TextStyles.darkBold14.copyWith(color: AppColors.blackColor),
        ),
      ),
    );
  }
}
