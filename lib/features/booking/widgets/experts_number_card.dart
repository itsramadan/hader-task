import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/helper/constant.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

import '../../../main_widgets/custom_card.dart';

class ExpertsNumberCard extends StatelessWidget {
  const ExpertsNumberCard({super.key});

  @override
  Widget build(BuildContext context) {
    BookingBloc bloc = BookingBloc.instance;
    return CustomCard(
      title: "Number of experts",
      icon: "group",
      child: Row(
        children: [
          Text(
            "Required experts count",
            style: AppTextStyles.w500.copyWith(
              fontSize: 13.sp,
              color: Styles.DARK_GREY_COLOR,
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap: () {
              bloc.onDecreaseExpert();
            },
            child: SvgPicture.asset(
              Constants.getSvg("minus"),
              colorFilter: ColorFilter.mode(
                bloc.expertsCount != 1 ? Styles.PRIMARY_COLOR : Styles.GREY_COLOR,
                BlendMode.srcIn,
              ),
            ),
          ),
          Container(
            height: 36,
            width: 36,
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: Styles.LIGHT_GREY_BORDER,
            ),
            child: Center(
              child: Text(
                "${bloc.expertsCount}",
                style: AppTextStyles.w500.copyWith(fontSize: 15.sp),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              bloc.onIncreaseExpert();
            },
            child: SvgPicture.asset(
              Constants.getSvg("plus"),
              colorFilter: ColorFilter.mode(
                Styles.PRIMARY_COLOR,
                BlendMode.srcIn,
              ),
            ),
          ),
          8.horizontalSpace,
        ],
      ),
    );
  }
}
