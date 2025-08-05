import 'package:flutter/material.dart';

class TappableIconButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;
  const TappableIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.size = 30,
  });

  @override
  State<TappableIconButton> createState() => TappableIconButtonState();
}

class TappableIconButtonState extends State<TappableIconButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: Icon(
        widget.icon,
        color:
            _isPressed
                ? widget.iconColor?.withValues(alpha: 0.7) ??
                    Colors.white.withValues(alpha: 0.7)
                : widget.iconColor ?? Colors.white,
        size: widget.size,
      ),
    );
  }
}
