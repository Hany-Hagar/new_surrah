import 'custom_text.dart';
import '../utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MTextFormField extends StatelessWidget {
  // Data
  final String? initialValue;
  final TextEditingController? controller;
  final TextEditingController? passwordController;

  // Input behavior
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool obscureText;
  final bool autocorrect;
  final bool readOnly;

  // Size
  final int? minLines;
  final int? maxLines;
  final int? maxLength;

  // Text
  final String? hintText;
  final String? labelText;
  final double fontSize;
  final TextAlign? textAlign;

  // Icons
  final IconData? prefixIcon;
  final VoidCallback? prefixTap;
  final IconData? suffixIcon;
  final VoidCallback? suffixTap;

  // Events
  final VoidCallback? onTap;
  final ValueChanged<String?>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldSetter<String>? onSaved;

  // Focus & validation
  final FocusNode? focusNode;
  final String? Function(String?)? validator;

  const MTextFormField({
    super.key,

    // Data
    this.initialValue,
    this.controller,
    this.passwordController,

    // Input behavior
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obscureText = false,
    this.autocorrect = false,
    this.readOnly = false,

    // Size
    this.minLines = 1,
    this.maxLines = 1,
    this.maxLength,

    // Text
    this.hintText,
    this.labelText,
    this.fontSize = 15,
    this.textAlign,

    // Icons
    this.prefixIcon,
    this.prefixTap,
    this.suffixIcon,
    this.suffixTap,

    // Events
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
    this.onSaved,

    // Focus & validation
    this.focusNode,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final family = AppFont.body.family(isArabic);

    return TextFormField(
      // Data
      initialValue: initialValue,
      controller: controller,

      // Input behavior
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      obscureText: obscureText,
      autocorrect: autocorrect,
      readOnly: readOnly,

      // Size
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,

      // Text: الخط والحجم بس، واللون والباقي من الثيم (الـ hint بيورث الخط ده)
      style: TextStyle(
        fontFamily: family,
        fontSize: fontSize.sp,
        fontWeight: FontWeight.w600,
      ),
      textAlign: textAlign ?? TextAlign.start,
      textAlignVertical: TextAlignVertical.center,

      // Events
      onTap: onTap,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      onSaved: onSaved,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),

      // Focus & validation
      focusNode: focusNode,
      validator:
          validator ??
          (value) => Validators.validate(
            keyboardType: keyboardType,
            value: value,
            confirmPasswordController: passwordController,
          ),

      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: _icon(prefixIcon, prefixTap, isPrefix: true),
        suffixIcon: _icon(suffixIcon, suffixTap, isPrefix: false),
        prefixIconConstraints: BoxConstraints(minWidth: 30.w, minHeight: 0),
        suffixIconConstraints: BoxConstraints(minWidth: 30.w, minHeight: 0),
        errorStyle: TextStyle(
          fontFamily: family,
          fontSize: 12.sp,
          fontWeight: FontWeight.w500,
          color: scheme.error,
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
          start: isPrefix ? 8.w : 4.w,
          end: isPrefix ? 4.w : 8.w,
        ),
        child: Icon(icon, size: 22.sp),
      ),
    );
  }
}
