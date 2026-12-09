import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

import '../../../helper/constant.dart';

class BookingSummary extends StatelessWidget {
  const BookingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    BookingBloc bloc = BookingBloc.instance;
    return Container(
      width: 1.sh,
      decoration: BoxDecoration(
        color: Styles.GREY_COLOR.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Column(
        children: [
          Container(
            width: 1.sh,
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            decoration: BoxDecoration(
              color: Styles.PRIMARY_COLOR,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.r),
                topRight: Radius.circular(15.r),
              ),
            ),
            child: Row(
              children: [
                Text(
                  "${bloc.staffValue?.label} Package",
                  style: AppTextStyles.w600.copyWith(color: Styles.WHITE_COLOR),
                ),
                Spacer(),
                Container(
                  height: 24.h,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Styles.HIGHLIGHT_COLOR.withValues(alpha: .3),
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
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
            child: Column(
              children: [
                Container(
                  width: 1.sh,
                  padding: EdgeInsets.symmetric(
                    vertical: 20.h,
                    horizontal: 12.w,
                  ),
                  decoration: BoxDecoration(
                    color: Styles.WHITE_COLOR,
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            Constants.getSvg("sar"),
                            width: 15,
                            colorFilter: ColorFilter.mode(
                              Styles.PRIMARY_COLOR,
                              BlendMode.srcIn,
                            ),
                          ),
                          4.horizontalSpace,
                          Text(
                            "104.28",
                            style: AppTextStyles.w700.copyWith(
                              fontSize: 22.sp,
                              color: Styles.PRIMARY_COLOR,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "Value Added Tax (VAT)",
                        style: AppTextStyles.w500.copyWith(
                          fontSize: 11.sp,
                          color: Styles.GREY_COLOR,
                        ),
                      ),
                    ],
                  ),
                ),

                if (bloc.showPackage == true) ...[
                  12.verticalSpace,
                  SummeryDetails("Nationality", "${bloc.staffValue?.label}"),
                  SummeryDetails("Service type", "Single visit"),
                  SummeryDetails("Expert count", "1"),
                  SummeryDetails("Period", "Morning"),
                  SummeryDetails("Visit Period", "8:00 AM - 12:00 PMs"),
                  SummeryDetails("Visit Days", ""),
                  SummeryDetails("", "Mon 07/12", isDate: true),
                  SummeryDetails("Visit Duration", "4 Hours"),
                  SummeryDetails("Arrival Time", "7:30 AM - 10:00 AM"),
                ],
                12.verticalSpace,
                Builder(
                  builder: (showContext) {
                    return GestureDetector(
                      onTap: () {
                        bloc.onShowPackage();
                        if (bloc.showPackage == true) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            final c = bloc.scrollController;
                            if (!c.hasClients) return;
                            c.animateTo(
                              c.position.maxScrollExtent,
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.easeInOut,
                            );
                          });
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${bloc.showPackage == true ? "Hide" : "Show"} Package Details",
                            style: AppTextStyles.w700.copyWith(
                              fontSize: 12.sp,
                              color: Styles.PRIMARY_COLOR,
                            ),
                          ),
                          Icon(
                            bloc.showPackage == true
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: Styles.PRIMARY_COLOR,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SummeryDetails extends StatelessWidget {
  final String? title;
  final String? subTitle;
  final bool? isDate;

  const SummeryDetails(this.title, this.subTitle, {this.isDate, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title ?? "",
            style: AppTextStyles.w500.copyWith(
              fontSize: 13.sp,
              color: Styles.GREY_COLOR,
            ),
          ),
          if (isDate == true) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Styles.HIGHLIGHT_COLOR,
                border: Border.all(color: Styles.PRIMARY_COLOR, width: 0.5),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Center(
                child: Text(
                  subTitle ?? "",
                  style: AppTextStyles.w700.copyWith(
                    fontSize: 12.sp,
                    color: Styles.PRIMARY_COLOR,
                  ),
                ),
              ),
            ),
          ] else ...[
            Text(
              subTitle ?? "",
              style: AppTextStyles.w500.copyWith(fontSize: 13.sp),
            ),
          ],
        ],
      ),
    );
  }
}
