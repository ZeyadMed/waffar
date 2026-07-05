import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/style/assets.dart';

class WishlistGridWidget extends StatelessWidget {
  const WishlistGridWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.62,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: 9,
      itemBuilder: (_, __) => const WishlistProductCard(),
    );
  }
}

class WishlistProductCard extends StatelessWidget {
  const WishlistProductCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xffFFEEEE),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xffC91B1B), width: .5),
              ),
              child: Text(
                'discount_17'.tr(),
                style: const TextStyle(color: Color(0xffC91B1B), fontSize: 8),
              ),
            ),
          ),
          Gap(4),
          Expanded(
            child: Center(
              child: Image.asset(
                Assets.assetsImagesIphone,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Gap(4),
          Text(
            'scooter_name'.tr(),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(
                4,
                (_) => const Icon(Icons.star, size: 9, color: Colors.orange),
              ),
              const Icon(Icons.star_border, size: 9, color: Colors.orange),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            'prod_price_dummy'.tr(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
