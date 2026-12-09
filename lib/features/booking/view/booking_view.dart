import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hader/core/app_state.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/features/booking/widgets/package_selection_card.dart';
import 'package:hader/features/booking/widgets/staff_card.dart';
import 'package:hader/helper/constant.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

import '../../../main_widgets/custom_button.dart';
import '../widgets/booking_app_bar.dart';
import '../../../main_widgets/custom_card.dart';
import '../widgets/booking_submit.dart';
import '../widgets/booking_summary.dart';
import '../widgets/booking_type_switches.dart';
import '../widgets/date_selection_card.dart';
import '../widgets/experts_number_card.dart';
import '../widgets/shift_selection_card.dart';
import '../widgets/visit_period_card.dart';

class BookingView extends StatelessWidget {
  const BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BookingAppBar.appBar(),
      body: BlocBuilder<BookingBloc, AppState>(
          builder: (context, state) {
            BookingBloc bloc = BookingBloc.instance;
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    controller: bloc.scrollController,
                    physics: ClampingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        12.verticalSpace,
                        Text(
                          "HADER",
                          style: AppTextStyles.w800.copyWith(fontSize: 20.sp),
                        ),
                        BookingTypeSwitches(),
                        ShiftSelectionCard(),
                        12.verticalSpace,
                        VisitPeriodCard(),
                        12.verticalSpace,
                        StaffCard(),
                        12.verticalSpace,
                        if(bloc.staffValue != null)...[
                          PackageSelectionCard(),
                          12.verticalSpace,
                        ],
                        ExpertsNumberCard(),
                        12.verticalSpace,
                        DateSelectionCard(),
                        12.verticalSpace,
                        if(bloc.staffValue != null)...[
                          BookingSummary(),
                          12.verticalSpace,
                        ],
                      ],
                    ),
                  ),
                ),
                BookingSubmit(),
              ],
            );
          }
      ),
    );
  }
}
