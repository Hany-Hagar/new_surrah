import 'custom_text.dart';
import '../utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MTextFormField extends StatelessWidget {
  // Data
  final String? initialValue;
  final TextEditingController? controller;
  final TextEditingController? passwordController;

  // Input behavior
  final bool readOnly;
  final bool obscureText;
  final bool autocorrect;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;

  // Size
  final int? minLines;
  final int? maxLines;
  final int? maxLength;

  // Text
  final double fontSize;
  final double? height;
  final String? hintText;
  final String? labelText;
  final TextAlign? textAlign;

  // Style
  final bool dense;
  final bool bordered;
  final AppFont fontType;
  final double? letterSpacing;

  // Icons
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? prefixTap;
  final VoidCallback? suffixTap;

  // Events
  final VoidCallback? onTap;
  final FormFieldSetter<String>? onSaved;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  // Focus & validation
  final FocusNode? focusNode;
  final String? Function(String?)? validator;

  const MTextFormField({
    super.key,

    // Data
    this.controller,
    this.initialValue,
    this.passwordController,

    // Input behavior
    this.keyboardType,
    this.autofillHints,
    this.textInputAction,
    this.inputFormatters,
    this.readOnly = false,
    this.obscureText = false,
    this.autocorrect = false,

    // Size
    this.maxLength,
    this.minLines = 1,
    this.maxLines = 1,

    // Text
    this.hintText,
    this.textAlign,
    this.labelText,
    this.fontSize = 15,
    this.height,

    // Style
    this.bordered = true,
    this.fontType = AppFont.body,
    this.dense = false,
    this.letterSpacing,

    // Icons
    this.prefixTap,
    this.suffixTap,
    this.prefixIcon,
    this.suffixIcon,

    // Events
    this.onTap,
    this.onSaved,
    this.onChanged,
    this.onFieldSubmitted,

    // Focus & validation
    this.validator,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    final family = AppFont.body.family();
    final scheme = Theme.of(context).colorScheme;

    return TextFormField(
      // Data
      controller: controller,
      initialValue: initialValue,
      // Input behavior
      readOnly: readOnly,
      autocorrect: autocorrect,
      obscureText: obscureText,
      keyboardType: keyboardType,
      autofillHints: autofillHints,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      // Size
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      // Text: الخط والحجم بس، واللون والباقي من الثيم (الـ hint بيورث الخط ده)
      textAlign: textAlign ?? TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      style: TextStyle(
        height: height,
        fontSize: fontSize.sp,
        fontWeight: FontWeight.w600,
        fontFamily: fontType.family(),
        letterSpacing: letterSpacing?.sp,
      ),
      // Events
      onTap: onTap,
      onSaved: onSaved,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      // Focus & validation
      focusNode: focusNode,
      validator:
          validator ??
          (value) => Validators.validate(
            value: value,
            keyboardType: keyboardType,
            confirmPasswordController: passwordController,
          ),
      decoration: InputDecoration(
        // من غير حدود وخلفية لما bordered = false (زي رقم الرصيد)
        hintText: hintText,
        isCollapsed: dense,
        labelText: labelText,
        filled: bordered ? null : false,
        border: bordered ? null : InputBorder.none,
        contentPadding: dense ? EdgeInsets.zero : null,
        errorBorder: bordered ? null : InputBorder.none,
        enabledBorder: bordered ? null : InputBorder.none,
        focusedBorder: bordered ? null : InputBorder.none,
        constraints: dense ? const BoxConstraints() : null,
        focusedErrorBorder: bordered ? null : InputBorder.none,
        prefixIcon: _icon(prefixIcon, prefixTap, isPrefix: true),
        suffixIcon: _icon(suffixIcon, suffixTap, isPrefix: false),
        prefixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 30.w),
        suffixIconConstraints: BoxConstraints(minHeight: 0, minWidth: 30.w),
        errorStyle: TextStyle(
          fontSize: 12.sp,
          fontFamily: family,
          color: scheme.error,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget? _icon(IconData? icon, VoidCallback? onTap, {required bool isPrefix}) {
    if (icon == null) return null;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          end: isPrefix ? 4.w : 8.w,
          start: isPrefix ? 8.w : 4.w,
        ),
        child: Icon(icon, size: 22.sp),
      ),
    );
  }
}
