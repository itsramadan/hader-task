import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

import '../../../main_widgets/custom_card.dart';

class StaffCard extends StatelessWidget {
  const StaffCard({super.key});

  @override
  Widget build(BuildContext context) {
    BookingBloc bloc = BookingBloc.instance;
    return CustomCard(
      title: "Staff Performance",
      subTitle: "Select staff nationality to view package",
      icon: "world",
      child: SizedBox(
        height: 40.h,
        child: ListView.separated(
          itemCount: bloc.staff.length,
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          separatorBuilder: (c,i) => 8.horizontalSpace,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                bloc.onChangeStaff(bloc.staff[index]);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 14.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: bloc.staffValue?.value == bloc.staff[index].value ? Styles.PRIMARY_COLOR : Styles.LIGHT_GREY_BORDER,
                ),
                child: Center(
                  child: Text(
                    bloc.staff[index].label,
                    style: AppTextStyles.w600.copyWith(
                      fontSize: 13.sp,
                      color: bloc.staffValue?.value == bloc.staff[index].value ? Styles.WHITE_COLOR : Styles.BLACK_COLOR,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
