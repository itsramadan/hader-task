import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hader/helper/styles.dart';
import 'package:hader/helper/text_styles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hader/main_widgets/single_select_bottom_sheet.dart';

import '../../helper/constant.dart';
import '../../main_models/select_option_model.dart';

class SingleSelectInputField extends StatefulWidget {
  const SingleSelectInputField({
    super.key,
    this.onChange,
    this.errorText,
    this.hintText,
    this.labelText,
    this.withBottomPadding = true,
    this.hasError = false,
    this.hasSearch = false,
    this.initialValue,
    required this.valueSet,
    this.isExpanded = true,
    this.padding,
    this.margin,
    this.color,
    this.borderColor,
    this.height,
    this.radius,
    this.suffixIcon,
    this.prefixIcon,
    this.showDropIcon = true,
    this.labelHintText,
    this.readOnly,
  });

  final String? hintText;
  final String? labelText;
  final String? labelHintText;
  final String? errorText;
  final bool? readOnly;
  final bool hasError;
  final bool hasSearch;
  final bool? isExpanded;
  final bool? showDropIcon;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Color? borderColor;
  final double? height;
  final double? radius;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Function(SelectOption)? onChange;
  final bool withBottomPadding;
  final List<SelectOption> valueSet;
  final SelectOption? initialValue;

  @override
  State<SingleSelectInputField> createState() => _SingleSelectInputFieldState();
}

class _SingleSelectInputFieldState extends State<SingleSelectInputField> {
  SelectOption? value;

  @override
  void initState() {
    super.initState();
    value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (widget.labelText != null)
          Row(
            children: [
              Text(
                widget.labelText ?? "",
                style: AppTextStyles.w500.copyWith(fontSize: 12.sp),
              ),
              SizedBox(width: 4),
              Expanded(
                child: Text(
                  widget.labelHintText ?? "",
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.w400.copyWith(fontSize: 13.sp, color: Colors.grey),
                ),
              ),
            ],
          ),
        if (widget.labelText != null) const SizedBox(height: 8),
        GestureDetector(
          onTap: widget.readOnly == true ? null : () async {
            await showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              useSafeArea: true,
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: Radius.circular(24.r),
                ),
              ),
              builder: (context) => BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: SingleSelectBottomSheet(
                  valueSet: widget.valueSet,
                  selectedValue: value,
                  hasSearch: widget.hasSearch,
                  onSelect: (option) {
                    setState(() {
                      value = option;
                    });
                    widget.onChange?.call(option);
                  },
                ),
              ),
            );
            FocusScope.of(context).requestFocus(FocusNode());
          },
          child: Container(
            height: widget.height,
            margin: widget.margin ?? EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              color: widget.color ?? Styles.HIGHLIGHT_COLOR.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(widget.radius ?? 15.r),
              border: Border.all(color: widget.borderColor ?? (widget.hasError ? Styles.RED_COLOR : value!= null ? Styles.BORDER_COLOR : Styles.BORDER_COLOR)),
            ),
            child: Row(
              children: [
                if (widget.prefixIcon != null) ...[
                  Container(
                    height: 24.h,
                    width: 50.w,
                    child: widget.prefixIcon ?? SizedBox(),
                  ),
                ],
                if (widget.prefixIcon == null) SizedBox(width: 16.w),
                widget.isExpanded == true
                    ? Expanded(
                  child: Padding(
                    padding: widget.padding ?? EdgeInsets.symmetric(vertical: 16.h),
                    child: Text(
                      value != null
                          ? value!.label
                          : widget.hintText ?? "",
                      style: AppTextStyles.w600.copyWith(fontSize: 13.4.sp),
                    ),
                  ),
                )
                    : Padding(
                  padding: widget.padding ?? EdgeInsets.symmetric(vertical: 16.h),
                  child: Text(
                    value != null ? value!.label : widget.hintText ?? "",
                    style: AppTextStyles.w500.copyWith(fontSize: 13.sp, color: value != null ? null : Styles.GREY_COLOR),
                  ),
                ),
                if (widget.showDropIcon == true)
                  Container(
                    height: 18.h,
                    width: 50.w,
                    child: widget.suffixIcon ??
                        SvgPicture.asset(Constants.getSvg("arrow-down")),
                  ),
              ],
            ),
          ),
        ),
        if (widget.hasError) SizedBox(height: 8.h),
        if (widget.hasError)
          Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 16),
              SizedBox(width: 4),
              Text(widget.errorText ?? "Error", style: TextStyle(color: Colors.red)),
            ],
          ),
        if (widget.withBottomPadding) SizedBox(height: 16.h),
      ],
    );
  }
}