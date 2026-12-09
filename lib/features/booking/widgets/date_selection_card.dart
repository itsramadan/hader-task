import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/core/app_event.dart';
import 'package:hader/core/app_state.dart';
import 'package:hader/features/booking/widgets/shimmer_loading.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';
import 'package:hader/main_widgets/fields/date_input_field.dart';
import 'package:hader/navigation/custom_navigation.dart';

import '../../../main_widgets/custom_empty_view.dart';
import '../bloc/available_slot_bloc.dart';
import '../model/available_slot_model.dart';

class DateSelectionCard extends StatelessWidget {
  const DateSelectionCard({super.key});

  @override
  Widget build(BuildContext context) {
    AvailableSlotBloc bloc = AvailableSlotBloc.instance;
    return BlocBuilder<AvailableSlotBloc, AppState>(
      builder: (context, state) {
        return Container(
          width: 1.sh,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          decoration: BoxDecoration(
            color: Styles.WHITE_COLOR,
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Start Date",
                style: AppTextStyles.w600.copyWith(
                  fontSize: 15.sp,
                  color: Styles.DARK_GREY_COLOR,
                ),
              ),
              12.verticalSpace,
              DateInputField(
                color: Styles.PRIMARY_COLOR,
                hintText: "Start Date",
                initialValue: bloc.startDate,
                withBottomPadding: false,
                minDate: DateTime(
                  DateTime.now().year,
                  DateTime.now().month,
                  DateTime.now().day,
                ),
                suffixIcon: Icon(
                  CupertinoIcons.calendar,
                  color: Styles.WHITE_COLOR,
                ),
                onChange: (value) {
                  bloc.startDate = value;
                },
                onPick: () {
                  bloc.add(Update());
                  bloc.add(Get());
                },
              ),

              if (bloc.startDate != null) ...[
                16.verticalSpace,
                Text(
                  "Visit Days (1 day minimum)",
                  style: AppTextStyles.w600.copyWith(
                    fontSize: 15.sp,
                    color: Styles.DARK_GREY_COLOR,
                  ),
                ),
                12.verticalSpace,

                /// Get Data Section
                if (state is Loading) ...[
                  ListShimmer(itemCount: 3),
                ] else if (state is Error) ...[
                  CustomEmptyView(
                    message: state.error ?? "Something went wrong, please try again",
                  ),
                ] else if (state is Empty) ...[
                  CustomEmptyView(
                    message: "Oops! There is no data to show",
                    description: "Please try another date",
                  ),
                ] else ...[
                  SizedBox(
                    height: 65.h,
                    child: ListView.separated(
                      itemCount: bloc.model.data!.length,
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      separatorBuilder: (context, index) => 8.horizontalSpace,
                      itemBuilder: (context, index) {
                        AvailableSlotData? dateItem = bloc.model.data?[index];
                        return GestureDetector(
                          onTap: () {
                            bloc.onSelectVisitDay(index);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            decoration: BoxDecoration(
                              color:
                                  bloc.selectedDays.contains(
                                        bloc.model.data?[index],
                                      ) ==
                                      true
                                  ? Styles.HIGHLIGHT_COLOR
                                  : Styles.LIGHT_GREY_BORDER,
                              border: Border.all(
                                color:
                                    bloc.selectedDays.contains(
                                          bloc.model.data?[index],
                                        ) ==
                                        true
                                    ? Styles.PRIMARY_COLOR
                                    : Styles.LIGHT_GREY_BORDER,
                              ),
                              borderRadius: BorderRadius.circular(15.r),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${dateItem?.dayName}",
                                  style: AppTextStyles.w700.copyWith(
                                    fontSize: 13.sp,
                                    color: Styles.PRIMARY_COLOR,
                                  ),
                                ),
                                4.verticalSpace,
                                Text(
                                  "${dateItem?.date}",
                                  style: AppTextStyles.w500.copyWith(
                                    fontSize: 12.sp,
                                    color: Styles.GREY_COLOR,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
  }
}
