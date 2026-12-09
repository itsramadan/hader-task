import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/main_widgets/custom_button.dart';

import '../../../main_widgets/custom_card.dart';
import '../bloc/bookingBloc.dart';

class ShiftSelectionCard extends StatelessWidget {
  const ShiftSelectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    BookingBloc bloc = BookingBloc.instance;
    return CustomCard(
      title: "Select shift",
      icon: "time",
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Row(
          children: [
            Expanded(
              child: CustomButton(
                text: "AM",
                color: bloc.shiftValue == 1
                    ? Styles.PRIMARY_COLOR
                    : Styles.BORDER_COLOR,
                textColor: bloc.shiftValue == 1
                    ? Styles.WHITE_COLOR
                    : Styles.BLACK_COLOR,
                onTap: () {
                  bloc.onChangeShift(1);
                },
              ),
            ),
            12.horizontalSpace,
            Expanded(
              child: CustomButton(
                text: "PM",
                color: bloc.shiftValue == 2
                    ? Styles.PRIMARY_COLOR
                    : Styles.BORDER_COLOR,
                textColor: bloc.shiftValue == 2
                    ? Styles.WHITE_COLOR
                    : Styles.BLACK_COLOR,
                onTap: () {
                  bloc.onChangeShift(2);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
