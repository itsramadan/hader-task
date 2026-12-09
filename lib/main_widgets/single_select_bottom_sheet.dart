import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hader/main_widgets/custom_button.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';
import 'package:hader/main_widgets/custom_empty_view.dart';
import 'package:hader/main_widgets/select_option_view.dart';
import 'package:hader/navigation/custom_navigation.dart';

import '../main_models/select_option_model.dart';

class SingleSelectBottomSheet extends StatefulWidget {
  const SingleSelectBottomSheet({
    Key? key,
    required this.onSelect,
    required this.valueSet,
    this.selectedValue,
    this.hasSearch,
  }) : super(key: key);
  final Function(SelectOption option) onSelect;
  final List<SelectOption> valueSet;
  final SelectOption? selectedValue;
  final bool? hasSearch;

  @override
  State<SingleSelectBottomSheet> createState() =>
      _SingleSelectBottomSheetState();
}

class _SingleSelectBottomSheetState extends State<SingleSelectBottomSheet> {
  SelectOption? selectValue;
  List<SelectOption>? values;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    selectValue = widget.selectedValue;
    if (widget.valueSet.isEmpty) {
      values = [];
    } else {
      values = [...widget.valueSet];
    }
  }

  search(String? value) {
    if (value != null) {
      values = [
        ...widget.valueSet.where((element) {
          return element.label
              .toLowerCase()
              .contains(value.toLowerCase().trim()) || element.subLabel
          !.toLowerCase()
              .contains(value.toLowerCase().trim());
        }),
      ];
    } else {
      values = [...widget.valueSet];
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        height: 480,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 24.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Choose from list",
                    style: AppTextStyles.w600.copyWith(
                      fontSize: 14.sp,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => CustomNavigator.pop(),
                    child: Icon(
                      Icons.close,
                      color: Color(0xff8B97A3),
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.h),
              child: Divider(height: 1, color: Styles.BORDER_COLOR),
            ),
            Expanded(
              child: values!.isEmpty
                  ? CustomEmptyView()
                  : SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    children: [
                      ...List.generate(
                        values!.length,
                            (index) => GestureDetector(
                          onTap: () {
                            selectValue = values![index];
                            setState(() {});
                          },
                          child: SelectOptionView(
                            isSelected: selectValue != null
                                ? (selectValue!.value ==
                                values![index].value)
                                : false,
                            option: values![index],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: "Confirm",
                      onTap: () {
                        widget.onSelect(selectValue!);
                        CustomNavigator.pop();
                      },
                    ),
                  ),
                ],
              ),
            ),
            24.verticalSpace,
          ],
        ),
      ),
    );
  }
}