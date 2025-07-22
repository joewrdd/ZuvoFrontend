import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zuvo/utils/constants/colors.dart';

class FormDivider extends StatelessWidget {
  const FormDivider({super.key, required this.dividerText});

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            color: ConstantColors.darkGrey,
            thickness: 0.3,
            indent: 2,
            endIndent: 8,
          ),
        ),
        Text(
          dividerText,
          style: GoogleFonts.inter(
            fontSize: 10.5,
            color: ConstantColors.darkerGrey,
          ),
        ),
        Flexible(
          child: Divider(
            color: ConstantColors.darkGrey,
            thickness: 0.3,
            indent: 8,
            endIndent: 2,
          ),
        ),
      ],
    );
  }
}
