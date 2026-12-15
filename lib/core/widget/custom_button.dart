import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/core/theme/text_styles.dart';
import 'package:waffar/core/common_widget/label.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Widget? icon;
  final Color iconBackgroundColor;
  final Color backgroundColor;
  final Color? borderColor;
  final Color textColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry outerPadding;
  final double? width;
  final double? height;
  final VoidCallback onPressed;
  final bool isIcon;
  final double? fontSize;
  final FontWeight? fontWeight;

  const CustomButton({
    super.key,
    this.title = "",
    this.icon,
    this.backgroundColor = AppColors.primaryColor,
    this.textColor = Colors.white,
    this.borderRadius = 16.0,
    this.padding = const EdgeInsets.all(15),
    this.outerPadding = const EdgeInsets.symmetric(horizontal: 15.0),
    required this.onPressed,
    this.iconBackgroundColor = AppColors.whiteColor,
    this.isIcon = false,
    this.fontSize,
    this.borderColor,
    this.fontWeight,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: outerPadding,
      child: Material(
        color: backgroundColor,
        elevation:
            borderColor == null && backgroundColor == AppColors.primaryColor
            ? 2
            : 0,
        shadowColor: AppColors.primaryColor.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(borderRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Container(
            width: width ?? double.infinity,
            height: height ?? 52.h,
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              border: borderColor != null
                  ? Border.all(color: borderColor!)
                  : null,
            ),
            child: isIcon
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (icon != null) ...[icon!, Gap(10.w)],
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: LocalizedLabel(
                            text: title,
                            style: TextStyles.darkBold16.copyWith(
                              color: textColor,
                              fontWeight: fontWeight ?? FontWeight.w700,
                              fontSize: fontSize ?? 16.spMax,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: LocalizedLabel(
                      text: title,
                      style: TextStyles.darkBold16.copyWith(
                        color: textColor,
                        fontWeight: fontWeight ?? FontWeight.w700,
                        fontSize: fontSize ?? 16.spMax,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
