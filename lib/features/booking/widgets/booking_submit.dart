import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../helper/constant.dart';
import '../../../helper/styles.dart';
import '../../../helper/text_styles.dart';
import '../../../main_widgets/custom_button.dart';

class BookingSubmit extends StatelessWidget {
  const BookingSubmit({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(color: Styles.WHITE_COLOR),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "TOTAL",
                style: AppTextStyles.w600.copyWith(
                  fontSize: 11.sp,
                  color: Styles.GREY_COLOR,
                ),
              ),
              Row(
                children: [
                  SvgPicture.asset(Constants.getSvg("sar"),
                    width: 15,
                    colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
                  ),
                  4.horizontalSpace,
                  Text(
                    "104.28",
                    style: AppTextStyles.w800.copyWith(fontSize: 18.sp),
                  ),
                ],
              ),
            ],
          ),
          CustomButton(width: 100.w, text: "Next"),
        ],
      ),
    );
  }
}
