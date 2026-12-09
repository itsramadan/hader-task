import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';

import '../main_models/select_option_model.dart';

class SelectOptionView extends StatelessWidget {
  const SelectOptionView({
    super.key,
    required this.isSelected,
    required this.option,
  });

  final bool isSelected;
  final SelectOption option;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      width: MediaQuery.of(context).size.height,
      padding: EdgeInsets.symmetric(horizontal: 16),
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isSelected != true
            ? Colors.white
            : Styles.PRIMARY_COLOR.withValues(alpha: 0.08),

        borderRadius: BorderRadius.circular(12),
        border: isSelected != true
            ? Border.all(color: Color(0xffF3EDF7), width: 1)
            : Border.all(
          color: Color(0xffF3EDF7),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              option.label,
              // textDirection: hasFlag ? TextDirection.ltr : null,
              // textAlign: hasFlag ? TextAlign.end : null,
              style: AppTextStyles.w500.copyWith(fontSize: 13.sp),
            ),
          ),

          Container(
            width: 18.h,
            height: 18.h,
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                  color: isSelected != true
                      ? Color(0xffE7E7E7)
                      : Styles.BLACK_COLOR
              ),
            ),
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected!=true
                      ? Colors.white
                      : Styles.PRIMARY_COLOR
              ),
            ),
          )
        ],
      ),
    );
  }
}