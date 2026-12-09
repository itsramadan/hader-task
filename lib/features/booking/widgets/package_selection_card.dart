import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

import '../../../main_widgets/custom_card.dart';

class PackageSelectionCard extends StatelessWidget {
  const PackageSelectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    BookingBloc bloc = BookingBloc.instance;
    return CustomCard(
      title: "Package Selection",
      icon: "gift",
      child: Container(
        height: 48.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: Styles.LIGHT_GREY_BORDER,
          border: Border.all(color: Styles.PRIMARY_COLOR),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(
              Icons.check_circle_rounded,
              color: Styles.PRIMARY_COLOR,
              size: 18.sp,
            ),
            6.horizontalSpace,
            Text(
              "${bloc.staffValue?.label} package",
              style: AppTextStyles.w700.copyWith(
                color: Styles.PRIMARY_COLOR,
                fontSize: 13.sp,
              ),
            ),
            Spacer(),
            Container(
              height: 24.h,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Styles.PRIMARY_COLOR,
                borderRadius: BorderRadius.circular(50.r),
              ),
              child: Center(
                child: Text(
                  "Available",
                  style: AppTextStyles.w700.copyWith(
                    color: Styles.WHITE_COLOR,
                    fontSize: 9.sp,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
