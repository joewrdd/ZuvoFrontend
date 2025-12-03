import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/constants/sizes.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CustomAuthFormField extends StatefulWidget {
  const CustomAuthFormField({
    super.key,
    required this.title,
    required this.example,
    this.isDescription = false,
    required this.icon,
    required this.iconColor,
    required this.iconSize,
    this.isPassword = false,
    this.controller,
    this.validator,
    this.errorText,
    this.onChanged,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final String title;
  final String example;
  final bool isDescription;
  final IconData icon;
  final Color iconColor;
  final double iconSize;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final String? errorText;
  final void Function(String)? onChanged;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  @override
  State<CustomAuthFormField> createState() => _CustomAuthFormFieldState();
}

class _CustomAuthFormFieldState extends State<CustomAuthFormField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          onChanged: widget.onChanged,
          textInputAction: widget.textInputAction,
          onFieldSubmitted: widget.onFieldSubmitted,
          cursorColor:
              isDark ? ConstantColors.fourthLight : ConstantColors.fourthDark,
          keyboardType:
              widget.isPassword
                  ? TextInputType.visiblePassword
                  : TextInputType.text,
          obscureText: _obscureText,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(
              left: ConstantSizes.defaultSpace - 10,
              right: ConstantSizes.defaultSpace - 10,
              top: widget.isDescription ? 30 : 17,
              bottom: 17,
            ),
            prefixIcon: Icon(
              widget.icon,
              color: widget.iconColor,
              size: widget.iconSize,
            ),
            suffixIcon:
                widget.isPassword
                    ? GestureDetector(
                      onTap: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                      child: Icon(
                        _obscureText
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: ConstantColors.textWhite,
                        size: 16,
                      ),
                    )
                    : null,
            errorStyle: TextStyle(
              fontFamily: 'SFProDisplay',
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Colors.red,
            ),
            fillColor: ConstantColors.thirdly.withValues(alpha: 0.1),
            filled: true,
            floatingLabelBehavior: FloatingLabelBehavior.never,
            label: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.example.isEmpty) const SizedBox(height: 10),
                Text(
                  widget.title,
                  style: TextStyle(
                    fontFamily: 'SFProDisplay',
                    fontSize: 12,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -0.25,
                    color:
                        isDark
                            ? ConstantColors.textWhite
                            : ConstantColors.darkBlack,
                  ),
                ),
                if (widget.example.isNotEmpty) const SizedBox(height: 5),
                Text(
                  widget.example,
                  style: TextStyle(
                    fontFamily: 'SFProDisplay',
                    fontSize: 10,
                    fontWeight: FontWeight.w300,
                    letterSpacing: -0.25,
                    color:
                        isDark
                            ? ConstantColors.textWhite.withValues(alpha: 0.35)
                            : ConstantColors.darkBlack.withValues(alpha: 0.35),
                  ),
                ),
              ],
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: ConstantColors.thirdly.withValues(alpha: 0.2),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(10),
              gapPadding: 10,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: ConstantColors.primary.withValues(alpha: 0.4),
                width: 1,
              ),
              borderRadius: BorderRadius.circular(10),
              gapPadding: 10,
            ),
          ),
          style: TextStyle(
            fontFamily: 'SFProDisplay',
            fontSize: 12,
            fontWeight: FontWeight.w300,
            letterSpacing: -0.15,
            color: isDark ? ConstantColors.textWhite : ConstantColors.darkBlack,
          ),
        ),
        if (widget.errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            widget.errorText!,
            style: TextStyle(
              fontFamily: 'SFProDisplay',
              fontSize: 10,
              fontWeight: FontWeight.w400,
              color: Colors.red,
            ),
          ),
        ],
      ],
    );
  }
}
