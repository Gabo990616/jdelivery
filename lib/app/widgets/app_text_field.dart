import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/theme/theme.dart';
import '../utils/utils.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.keyTextFormField,
    this.hintText,
    this.obscureText,
    this.controller,
    this.validator,
    this.autoDispose = true,
    this.multiline = false,
    this.keyboardType,
    this.contentPadding,
    this.hintStyle,
    this.enabled,
    this.onChanged,
    this.focusNode,
    this.onTap,
    this.inputFormatters,
    this.initialValue,
    this.readOnly,
    this.errorStyle,
    this.errorMaxLines,
    this.validateEmpty,
    this.prefixIcon,
    this.maxLength = 500,
    this.onPressedSearch,
    this.showFloatingLabel = true,
    this.disablePaste = false,
  });

  final Key? keyTextFormField;
  final String? initialValue;
  final String? hintText;
  final bool? obscureText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool autoDispose;
  final bool multiline;
  final TextInputType? keyboardType;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? hintStyle;
  final bool? enabled;
  final void Function(String)? onChanged;
  final FocusNode? focusNode;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;
  final bool? readOnly;
  final TextStyle? errorStyle;
  final int? errorMaxLines;
  final bool? validateEmpty;
  final Widget? prefixIcon;
  final int maxLength;
  final void Function()? onPressedSearch;
  final bool showFloatingLabel;
  final bool disablePaste;

  @override
  State createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscureText;
  late AnimationController animateController;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(width: 1, color: AppColors.lineBorderLight),
      borderRadius: const BorderRadius.all(Radius.elliptical(12, 12)),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          key: widget.keyTextFormField,
          enableIMEPersonalizedLearning: true,
          enableInteractiveSelection: widget.enabled ?? true,
          contextMenuBuilder: (context, editableTextState) {
            final List<ContextMenuButtonItem> buttonItems =
                editableTextState.contextMenuButtonItems;
            if (widget.disablePaste) {
              buttonItems.removeWhere((ContextMenuButtonItem buttonItem) {
                return buttonItem.type == ContextMenuButtonType.paste;
              });
            }
            return AdaptiveTextSelectionToolbar.buttonItems(
              anchors: editableTextState.contextMenuAnchors,
              buttonItems: buttonItems,
            );
          },
          canRequestFocus: widget.enabled ?? true,
          initialValue: widget.initialValue,
          onChanged: widget.onChanged,
          onTap: widget.onTap,
          focusNode: widget.focusNode,
          keyboardType:
              widget.keyboardType ??
              (widget.multiline ? TextInputType.multiline : null),
          controller: widget.controller,
          obscureText: _obscureText,
          readOnly: widget.readOnly ?? false,
          style: AppTextStyles.base,
          validator: widget.validateEmpty == true
              ? (value) {
                  if (value == null || value.isEmpty) {
                    return "Cannot be empty";
                  }
                  return null;
                }
              : widget.validator,
          enabled: widget.enabled,
          inputFormatters: widget.inputFormatters,
          decoration: InputDecoration(
            labelText: widget.hintText,
            floatingLabelStyle: AppTextStyles.base.copyWith(
              color: AppColors.hintText,
            ),
            floatingLabelBehavior: widget.showFloatingLabel
                ? FloatingLabelBehavior.auto
                : FloatingLabelBehavior.never,
            labelStyle: AppTextStyles.base.copyWith(color: AppColors.hintText),
            hintStyle:
                widget.hintStyle ??
                AppTextStyles.base.copyWith(color: AppColors.hintText),
            isDense: true,
            filled: true,
            fillColor: widget.enabled == false
                ? AppColors.neutral100
                : AppColors.neutral0,
            disabledBorder: border,
            enabledBorder: border,
            border: border,
            errorStyle: widget.errorStyle ?? AppTextStyles.base,
            errorMaxLines: widget.errorMaxLines ?? 2,
            hintText: widget.showFloatingLabel ? null : widget.hintText,
            contentPadding:
                widget.contentPadding ?? EdgeInsets.symmetric(horizontal: 16.w),
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.obscureText != null
                ? GestureDetector(
                    onTap: () {
                      setState(() {
                        _obscureText = !_obscureText;
                        _obscureText
                            ? animateController.reverse()
                            : animateController.forward();
                      });
                    },
                    child: Icon(
                      _obscureText
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 16.h,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          maxLength: widget.maxLength,
          buildCounter: Functions().getMaxCharsWidget,
        ),
      ],
    );
  }
}
