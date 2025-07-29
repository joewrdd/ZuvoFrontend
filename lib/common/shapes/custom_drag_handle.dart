import 'package:flutter/material.dart';
import 'package:zuvo/utils/constants/colors.dart';
import 'package:zuvo/utils/helpers/helper.dart';

class CustomDragHandle extends StatelessWidget {
  final double? width;
  final double? height;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const CustomDragHandle({
    super.key,
    this.width = 40,
    this.height = 4,
    this.color,
    this.padding = const EdgeInsets.only(top: 12, bottom: 8),
  });

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    return Container(
      width: double.infinity,
      padding: padding,
      child: Center(
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color:
                color ??
                (isDark
                    ? ConstantColors.fourthLight.withOpacity(0.3)
                    : ConstantColors.fourthDark.withOpacity(0.3)),
            borderRadius: BorderRadius.circular((height ?? 4) / 2),
          ),
        ),
      ),
    );
  }
}

// Alternative animated drag handle
class AnimatedDragHandle extends StatefulWidget {
  final double? width;
  final double? height;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  const AnimatedDragHandle({
    super.key,
    this.width = 40,
    this.height = 4,
    this.color,
    this.padding = const EdgeInsets.only(top: 12, bottom: 8),
  });

  @override
  State<AnimatedDragHandle> createState() => _AnimatedDragHandleState();
}

class _AnimatedDragHandleState extends State<AnimatedDragHandle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.3,
      end: 0.6,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Auto-animate on mount
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = HelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: () {
        _controller.forward().then((_) => _controller.reverse());
      },
      child: Container(
        width: double.infinity,
        padding: widget.padding,
        child: Center(
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Container(
                width: widget.width,
                height: widget.height,
                decoration: BoxDecoration(
                  color: (widget.color ??
                          (isDark
                              ? ConstantColors.fourthLight
                              : ConstantColors.fourthDark))
                      .withOpacity(_animation.value),
                  borderRadius: BorderRadius.circular((widget.height ?? 4) / 2),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
