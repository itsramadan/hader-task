import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/helper/styles.dart';
import 'package:shimmer/shimmer.dart';

class ListShimmer extends StatelessWidget {
  const ListShimmer({required this.itemCount, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Styles.LIGHT_GREY_BORDER,
      highlightColor: Colors.white,
      child: SizedBox(
        height: 65.h,
        child: ListView.separated(
          itemCount: itemCount,
          scrollDirection: Axis.horizontal,
          separatorBuilder: (context, index) => 8.horizontalSpace,
          itemBuilder: (_, __) => Container(
            width: 100.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              color: Styles.LIGHT_GREY_BORDER,
            ),
          ),
        ),
      ),
    );
  }
}
