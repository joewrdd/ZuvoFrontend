import 'package:flutter/widgets.dart';
import 'package:zuvo/utils/constants/colors.dart';

class VerticalLineContainer extends StatelessWidget {
  const VerticalLineContainer({super.key, this.color});
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color ?? ConstantColors.darkerGrey.withValues(alpha: 0.7),
      width: 1.0,
    );
  }
}
