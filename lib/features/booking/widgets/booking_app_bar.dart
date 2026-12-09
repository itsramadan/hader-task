import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hader/helper/constant.dart';
import 'package:hader/helper/styles.dart';

import '../../../helper/text_styles.dart';

class BookingAppBar{
  static appBar(){
    return AppBar(
      backgroundColor: Styles.WHITE_COLOR,
      centerTitle: true,
      bottom: PreferredSize(preferredSize: Size(0, 10), child: SizedBox()),
      title: Column(
        children: [
          Image.asset(Constants.getAsset("logo"), height: 24.h),
          8.verticalSpace,
          Container(
            height: 24.h,
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Styles.HIGHLIGHT_COLOR,
              borderRadius: BorderRadius.circular(24.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(Constants.getSvg("location"), height: 12.h,),
                4.horizontalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
                  child: Text(
                    "home",
                    style: AppTextStyles.w500.copyWith(
                      fontSize: 12.sp,
                    ),
                  ),
                ),
                2.horizontalSpace,
                Icon(Icons.keyboard_arrow_down, size: 14)
              ],
            ),
          ),
        ],
      ),
      leadingWidth: 75.w,
      leading: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15.r),
          color: Styles.WHITE_COLOR,
          boxShadow: [
            BoxShadow(
              color: Styles.BORDER_COLOR,
              blurRadius: 10,
            ),
          ],
        ),
        child: Center(
          child: Icon(Icons.arrow_back_ios_new, size: 18.sp,),
        ),

      ),
    );
  }
}