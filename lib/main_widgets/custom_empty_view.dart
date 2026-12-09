import 'package:hader/helper/constant.dart';
import 'package:hader/helper/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/helper/text_styles.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomEmptyView extends StatelessWidget {
  final String? icon;
  final String? message;
  final String? description;
  final EdgeInsetsGeometry? padding;

  const CustomEmptyView(
      {super.key, this.message, this.padding, this.description, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(vertical: 12.h),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              icon ?? Constants.getSvg("error"),
              height: 32.h,
              width: 32.w,
            ),
            8.verticalSpace,
            Text(
              message ?? "Oops! There is no data to show",
              textAlign: TextAlign.center,
              style: AppTextStyles.w500.copyWith(fontSize: 14.sp),
            ),
            if (description != null) ...[
              4.verticalSpace,
              Text(
                description ?? "",
                textAlign: TextAlign.center,
                style: AppTextStyles.w400.copyWith(
                  fontSize: 13.sp,
                  color: Styles.GREY_TEXT_COLOR,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}