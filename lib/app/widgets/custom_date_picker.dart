import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../core/theme/theme.dart';
import '../utils/utils.dart';

class CustomDatePicker extends StatelessWidget {
  const CustomDatePicker({
    super.key,
    this.keyTextFormField,
    this.isAgeRestricted = false,
    this.hintText = "MM / DD / YYYY",
    this.errorStyle,
    this.errorMaxLines,
    required this.selectedDate,
    required this.dateController,
    this.lastDate,
    this.firstDate,
    this.validateEmpty,
    this.enabled,
    this.maxLength = 20,
  });

  final Key? keyTextFormField;
  final bool isAgeRestricted;
  final String hintText;
  final bool? validateEmpty;
  final TextStyle? errorStyle;
  final int? errorMaxLines;
  final bool? enabled;
  final Rx<DateTime> selectedDate;
  final TextEditingController dateController;
  final DateTime? lastDate;
  final DateTime? firstDate;
  final int maxLength;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      // because Samsung devices have not defined TextInputType.datetime (or are not using it)
      // and, therefore, they are not showing date separators ("/", ":", "-") in the keyboard
      // shown, then we default the keyboard to TextInputType.numberWithOptions where the user
      // is going to be able to enter the date with separators with the required date format.
      keyboardType: TextInputType.text,
      firstDate: firstDate != null ? firstDate! : DateTime(1900, 1),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != selectedDate.value) {
      selectedDate(picked);
      DateFormat dateFormat = DateFormat("MM / dd / yyyy");
      dateController.text = dateFormat.format(picked).trim();
    }
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(width: 1, color: AppColors.lineBorderLight),
      borderRadius: const BorderRadius.all(Radius.elliptical(12, 12)),
    );
    return TextFormField(
      key: keyTextFormField,
      controller: dateController,
      style: AppTextStyles.base,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
        labelText: hintText,
        labelStyle: const TextStyle(color: AppColors.hintText),
        hintStyle: AppTextStyles.base.copyWith(color: AppColors.hintText),
        errorStyle: errorStyle ?? AppTextStyles.base,
        errorMaxLines: errorMaxLines ?? 2,
        isDense: true,
        filled: true,
        fillColor: enabled == false ? AppColors.neutral100 : AppColors.neutral0,
        border: border,
        disabledBorder: border,
        enabledBorder: border,
        suffixIcon: GestureDetector(
          onTap: () => _selectDate(context),
          child: const Icon(
            Icons.calendar_today_outlined,
            color: AppColors.surfaceBrandLight,
          ),
        ),
      ),
      autofocus: false,
      canRequestFocus: false,
      enableInteractiveSelection: false,
      validator: validateEmpty == true
          ? (value) {
              if (value == null || value.isEmpty) {
                return "Cannot be empty";
              }
              return null;
            }
          : null,
      onTap: () {
        // hiding keyboard if shown
        FocusScope.of(context).requestFocus(FocusNode());
        _selectDate(context);
      },
      maxLength: maxLength,
      buildCounter: Functions().getMaxCharsWidget,
    );
  }
}
