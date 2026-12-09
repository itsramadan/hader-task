import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hader/helper/constant.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';
import 'package:hader/main_models/select_option_model.dart';
import 'package:hader/main_widgets/custom_card.dart';

import '../../../main_widgets/fields/single_select_input_field.dart';

class VisitPeriodCard extends StatelessWidget {
  const VisitPeriodCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      title: "Visit Period",
      icon: "time",
      child: Column(
        children: [
          Container(
            width: 1.sw,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Styles.PRIMARY_COLOR,
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: Column(
              children: [
                Text(
                  "8:00 AM - 12:00 PM",
                  style: AppTextStyles.w600.copyWith(
                    color: Styles.WHITE_COLOR,
                    fontSize: 13,
                  ),
                ),
                4.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4),
                  decoration: BoxDecoration(
                    color: Styles.HIGHLIGHT_COLOR.withValues(alpha: .3),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(Constants.getSvg("time-outline"), colorFilter: ColorFilter.mode(Styles.WHITE_COLOR, BlendMode.srcIn),height: 14,),
                      4.horizontalSpace,
                      Text(
                        "Arrival : 7:30 AM - 10:00 AM",
                        style: AppTextStyles.w500.copyWith(
                          color: Styles.WHITE_COLOR,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          12.verticalSpace,
          SingleSelectInputField(
            hintText: "Arrival Time",
            withBottomPadding: false,
            prefixIcon: CircleAvatar(
              radius: 17.r,
              backgroundColor: Styles.PRIMARY_COLOR.withValues(alpha: 0.1),
              child: Center(
                child: SvgPicture.asset(Constants.getSvg("time-outline"), height: 16.h,),
              ),
            ),
            valueSet: [
              SelectOption(1, "7:30 AM - 10:00 AM"),
              SelectOption(2, "10:30 AM - 12:00 PM"),
            ],
          ),
        ],
      ),
    );
  }
}
