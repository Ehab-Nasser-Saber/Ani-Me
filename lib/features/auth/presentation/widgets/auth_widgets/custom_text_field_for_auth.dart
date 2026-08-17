import 'package:flutter/material.dart';

import '../../../../../core/color/colors.dart';

class CustomTextFieldForAuth extends StatefulWidget {
  const CustomTextFieldForAuth({
    Key? key,
    this.textEditingController,
    this.obscureText,
    this.keyboardType,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.onClickSuffixIcon,
    this.onEditingComplete,
    this.prefixColor,
    this.validator,
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
    this.autoValidateMode,
    this.onSaved,
    this.scrollController,
    this.validate = false,
    this.errorText,
    this.isFieldDone = false,
    this.maxLines = 1,
    this.style,
    this.contentPadding,
    this.prefix,
    this.suffixIconConstraints,
    this.readOnly = false,
    this.textAlign,
    this.labelText,
    this.outerBorder,
    this.textStyle,
  }) : super(key: key);
  final TextEditingController? textEditingController;
  final bool? obscureText, validate, isFieldDone;
  final TextInputType? keyboardType;
  final String? hintText, errorText, labelText;
  final Widget? suffixIcon;
  final IconData? prefixIcon;
  final Function? onClickSuffixIcon;
  final VoidCallback? onEditingComplete;
  final Color? prefixColor;
  final FormFieldValidator<String>? validator;
  final GestureTapCallback? onTap;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final AutovalidateMode? autoValidateMode;
  final FormFieldSetter<String>? onSaved;
  final ScrollController? scrollController;
  final int? maxLines;
  final TextStyle? style;
  final EdgeInsetsGeometry? contentPadding;
  final Widget? prefix;
  final BoxConstraints? suffixIconConstraints;
  final bool? readOnly;
  final TextAlign? textAlign;
  final BoxBorder? outerBorder;
  final TextStyle? textStyle;

  @override
  CustomTextFieldForAuthState createState() => CustomTextFieldForAuthState();
}

class CustomTextFieldForAuthState extends State<CustomTextFieldForAuth> {
  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(12);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = !widget.validate!
        ? primaryColor.withValues(alpha: 0.35)
        : errorColor;
    final activeColor = !widget.validate! ? primaryColor : errorColor;

    return TextFormField(
      validator: widget.validator,
      onChanged: widget.onChanged,
      onSaved: widget.onSaved,
      onTap: widget.onTap,
      textAlign: widget.textAlign ?? TextAlign.left,
      controller: widget.textEditingController,
      obscureText: widget.obscureText!,
      keyboardType: widget.keyboardType,
      cursorHeight: 20,
      readOnly: widget.readOnly!,
      onEditingComplete: widget.onEditingComplete,
      style: widget.textStyle,
      scrollController: widget.scrollController,
      maxLines: widget.maxLines,
      decoration: InputDecoration(
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        filled: true,
        fillColor: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.035),
        border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: activeColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: const BorderSide(color: errorColor, width: 1.5),
        ),
        contentPadding:
            widget.contentPadding ??
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        prefixIcon: widget.prefixIcon != null
            ? Icon(widget.prefixIcon, size: 20, color: activeColor)
            : null,
        suffixIconConstraints:
            widget.suffixIconConstraints ?? const BoxConstraints(maxWidth: 45),
        suffixIcon: widget.suffixIcon,
        hintText: widget.hintText,
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Theme.of(context).hintColor,
            ),
        labelStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 15,
              color: activeColor,
            ),
        labelText: widget.labelText,
        errorText: widget.errorText != "" ? widget.errorText : null,
        errorStyle: Theme.of(context)
            .textTheme
            .bodyLarge!
            .copyWith(height: 1, color: errorColor),
        prefix: widget.prefix,
      ),
    );
  }
}
