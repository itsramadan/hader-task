import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hader/helper/constant.dart';
import 'package:hader/helper/text_styles.dart';

import '../helper/styles.dart';

class CustomCard extends StatelessWidget {
  final Widget? child;
  final String? title;
  final String? subTitle;
  final String? icon;
  const CustomCard({super.key, this.child, this.title, this.subTitle, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sh,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Styles.WHITE_COLOR,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 17.r,
                backgroundColor: Styles.PRIMARY_COLOR.withValues(alpha: 0.1),
                child: Center(
                  child: SvgPicture.asset(Constants.getSvg("$icon"), height: 20.h,),
                ),
              ),
              12.horizontalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  // if(subTitle == null) 6.verticalSpace,
                  Text(
                    "$title",
                    style: AppTextStyles.w700.copyWith(
                      fontSize: 15.sp,
                    ),
                  ),
                  if(subTitle != null)
                  Text(
                    "$subTitle",
                    style: AppTextStyles.w400.copyWith(
                      fontSize: 12.sp,
                      color: Styles.GREY_COLOR,
                    ),
                  ),
                ],
              ),
            ],
          ),
          if(child != null) 16.verticalSpace,
          child ?? SizedBox(),
        ],
      ),
    );
  }
}