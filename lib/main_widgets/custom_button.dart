import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
        this.height,
        this.width,
        this.borderColor,
        this.radius,
        this.text,
        this.color,
        this.loadingColor,
        this.textColor,
        this.textWeight,
        this.loading = false,
        this.loadingSize,
        this.textFontSize,
        this.gradient,
        this.onTap,
        this.padding,
        this.icon,
        this.prefixIcon,
        this.textStyle,
      });

  final double? height;
  final double? width;
  final double? radius;
  final String? text;
  final Color? color;
  final Color? textColor;
  final FontWeight? textWeight;
  final double? textFontSize;
  final Color? borderColor;
  final Widget? icon;
  final Widget? prefixIcon;
  final Function()? onTap;
  final bool loading;
  final double? loadingSize;
  final Gradient? gradient;
  final EdgeInsets? padding;
  final TextStyle? textStyle;
  final Color? loadingColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      // borderRadius: BorderRadius.circular(radius ?? 35.r),
      child: Container(
        width: width ,
        height: height ?? 45.h,
        margin: padding,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
          color: loading
              ? color == Colors.white ? Colors.white : Styles.PRIMARY_COLOR.withValues(alpha: 0.2)
              : color ?? Styles.PRIMARY_COLOR,
          borderRadius: BorderRadius.circular(radius ?? 15.r),
          gradient: gradient,
          border: Border.all(
            width: 1,
            color: loading ? Styles.PRIMARY_COLOR.withValues(alpha: 0.2) : borderColor ?? Colors.transparent,
          ),
        ),
        child: loading
            ? Center(
          child: SizedBox(
            height: loadingSize,
            width: loadingSize,
            child: CircularProgressIndicator(
              color: loadingColor ?? (color ?? Styles.PRIMARY_COLOR),
            ),
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (prefixIcon != null) prefixIcon!,
            if (prefixIcon != null) const SizedBox(width: 8),
            Text(
              text ?? "Click here",
              style: textStyle ?? AppTextStyles.w600.copyWith(
                fontSize: textFontSize ?? 15.sp,
                color: textColor ?? Colors.white,
                fontWeight: textWeight,
              ),
            ),
            if (icon != null) const SizedBox(width: 8),
            if (icon != null) icon!,
          ],
        ),
      ),
    );
  }
}