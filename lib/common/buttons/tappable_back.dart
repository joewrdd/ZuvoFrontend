import 'package:flutter/material.dart';

class TappableBack extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  const TappableBack({
    super.key,
    required this.icon,
    required this.onTap,
    required this.text,
    this.fontSize = 12,
    this.fontWeight = FontWeight.w700,
    this.iconColor,
    this.size = 30,
  });

  @override
  State<TappableBack> createState() => TappableBackState();
}

class TappableBackState extends State<TappableBack> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: Row(
        children: [
          Icon(
            widget.icon,
            color:
                _isPressed
                    ? widget.iconColor?.withValues(alpha: 0.7) ??
                        Colors.white.withValues(alpha: 0.7)
                    : widget.iconColor ?? Colors.white,
            size: widget.size,
          ),
          const SizedBox(width: 4),
          Text(
            widget.text,
            style: TextStyle(
              color:
                  _isPressed
                      ? Colors.white.withValues(alpha: 0.7)
                      : Colors.white,
              fontSize: widget.fontSize,
              fontWeight: widget.fontWeight,
              fontFamily: 'San Francisco',
            ),
          ),
        ],
      ),
    );
  }
}
