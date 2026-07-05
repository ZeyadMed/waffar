import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/common_widget/label.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/widget/custom_button.dart';
import 'package:waffar/core/widget/custom_text_field.dart';

class TrackOrderFormWidget extends StatefulWidget {
  const TrackOrderFormWidget({super.key});

  @override
  State<TrackOrderFormWidget> createState() => _TrackOrderFormWidgetState();
}

class _TrackOrderFormWidgetState extends State<TrackOrderFormWidget> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        border: Border.all(color: AppColors.blackColor.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _TrackIllustration(),

          LocalizedLabel(
            text: 'track_order_subtitle',
            style: TextStyles.blackRegular16.copyWith(
              color: AppColors.blackColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const Gap(20),
          Customtextfield(
            hintText: 'enter_order_number',
            textEditingController: _controller,
          ),
          const Gap(16),
          CustomButton(title: 'track_order_btn'.tr(), onPressed: () {}),
          const Gap(8),
        ],
      ),
    );
  }
}

class _TrackIllustration extends StatelessWidget {
  const _TrackIllustration();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'تتبع الطلب'.tr(),
          style: TextStyles.blackBold16.copyWith(fontSize: 18),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            color: AppColors.whiteColor,
            child: Image.asset(
              'assets/images/order.png',
              height: 200,
              width: 200,
            ),
          ),
        ),
      ],
    );
  }
}
