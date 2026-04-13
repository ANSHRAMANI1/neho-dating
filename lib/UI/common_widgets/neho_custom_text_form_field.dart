import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:neho_app/UI/common_widgets/neho_app_theme.dart';
import 'package:neho_app/infrastructure/commons/constants/font_constant.dart';

class NehoCustomTextFormField extends StatelessWidget {
  const NehoCustomTextFormField({
    super.key,
    required this.textEditingController,
    this.hintText,
    this.prefixIconPath,
    this.prefixIconTap,
    this.suffixIconPath,
    this.suffixIconTap,
    this.obscureText,
    this.borderRadius,
    this.textInputType,
    this.textInputAction,
    this.customValidator,
    this.focusNode,
    this.inputFormatter,
    required this.hasFocus,
    this.onTextChanged,
    this.maxLine,
    this.minLine,
  });

  final TextEditingController textEditingController;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatter;
  final String? hintText;
  final String? prefixIconPath;
  final String? suffixIconPath;
  final GestureTapCallback? suffixIconTap;
  final GestureTapCallback? prefixIconTap;
  final bool? obscureText;
  final BorderRadius? borderRadius;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? customValidator;
  final bool hasFocus;
  final ValueChanged<String>? onTextChanged;
  final int? maxLine;
  final int? minLine;
  @override
  Widget build(BuildContext context) {
    final customColors = Theme.of(context).extension<MyCustomColors>()!;
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16.0), // Optional: for rounded corners
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0), // Adjust blur intensity
            child: Container(
              width: double.infinity,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.black12, // Semi-transparent background for visibility
              ),
            ),
          ),
        ),
        TextFormField(
          focusNode: focusNode,
          controller: textEditingController,
          inputFormatters: inputFormatter ?? [],
          style: TextStyle(color: customColors.customTextFieldPrefixIconColor),
          obscureText: obscureText ?? false,
          keyboardType: textInputType ?? TextInputType.text,
          textInputAction: textInputAction ?? TextInputAction.done,
          decoration: InputDecoration(
            hintText: hintText ?? "",
            errorStyle: TextStyle(
              color: customColors.errorColor,
              fontSize: 14,
              fontFamily: FontConstant.archivoRegular,
            ),
            hintStyle: TextStyle(color: customColors.customTextFieldHintTextColor),
            prefixIcon: prefixIconPath != null
                ? InkWell(
                onTap: prefixIconTap,
                child:Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 16,
              ),
              child: SizedBox(
                child: SvgPicture.asset(
                  prefixIconPath!,
                  colorFilter: ColorFilter.mode(
                    customColors.customTextFieldPrefixIconColor!,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ))
                : null,
            suffixIcon: suffixIconPath != null
                ? InkWell(
              onTap: suffixIconTap,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 12.0,
                  horizontal: 16,
                ),
                child: SizedBox(
                  child: SvgPicture.asset(
                    suffixIconPath!,
                    colorFilter: ColorFilter.mode(
                      customColors.customTextFieldPrefixIconColor!,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            )
                : null,
            filled: true,
            fillColor: hasFocus
                ? customColors.customTextFieldActiveFilledColor
                : customColors.customTextFieldFilledColor,
            contentPadding: EdgeInsets.symmetric(
              vertical: 16,
              horizontal: prefixIconPath != null ? 0 : 16,
            ),
            border: OutlineInputBorder(
              borderRadius: borderRadius??BorderRadius.all(Radius.circular(16)),
              borderSide: BorderSide(
                width: 1,
                color: customColors.customTextFieldBorderColor!,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius:borderRadius?? BorderRadius.all(Radius.circular(16)),
              borderSide: BorderSide(
                width: 1,
                color: customColors.customTextFieldBorderColor!,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius??BorderRadius.all(Radius.circular(16)),
              borderSide: BorderSide(
                width: 1,
                color: customColors.customTextFieldActiveBorderColor!,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: borderRadius??BorderRadius.all(Radius.circular(16)),
              borderSide: BorderSide(width: 1, color: customColors.errorColor!),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: borderRadius??BorderRadius.all(Radius.circular(16)),
              borderSide: BorderSide(width: 1, color: customColors.errorColor!),
            ),
          ),maxLines: maxLine,
          minLines: minLine,
          validator: customValidator,
          onChanged: onTextChanged,
        ),
      ],
    );
  }
}
