import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/main_widgets/custom_button.dart';

class BookingTypeSwitches extends StatelessWidget {
  const BookingTypeSwitches({super.key});

  @override
  Widget build(BuildContext context) {
    BookingBloc bloc = BookingBloc.instance;
    return Container(
      height: 45.h,
      margin: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        color: Styles.GREY_COLOR.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              text: "Single Visit",
              color: bloc.visitTypeValue == 1 ? Styles.PRIMARY_COLOR : Colors.transparent,
              textColor: bloc.visitTypeValue == 1 ? Styles.WHITE_COLOR : Styles.BLACK_COLOR,
              onTap: () {
                bloc.onChangeVisitType(1);
              },
            ),
          ),
          Expanded(
            child: CustomButton(
              text: "Monthly Package",
              color: bloc.visitTypeValue == 2 ? Styles.PRIMARY_COLOR : Colors.transparent,
              textColor: bloc.visitTypeValue == 2 ? Styles.WHITE_COLOR : Styles.BLACK_COLOR,
              onTap: () {
                bloc.onChangeVisitType(2);
              },
            ),
          ),
        ],
      ),
    );
  }
}


// class BookingTypeSwitches extends StatefulWidget {
//   const BookingTypeSwitches({super.key});
//
//   @override
//   State<BookingTypeSwitches> createState() => _BookingTypeSwitchesState();
// }
//
// class _BookingTypeSwitchesState extends State<BookingTypeSwitches> with TickerProviderStateMixin {
//   TabController? controller;
//
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 2,
//       child: Container(),
//     );
//   }
// }
