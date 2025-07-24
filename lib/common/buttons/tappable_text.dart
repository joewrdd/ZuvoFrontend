import 'package:flutter/material.dart';

class TappableTextButton extends StatefulWidget {
  final String text;
  final double fontSize;
  final VoidCallback onTap;
  final FontWeight fontWeight;
  final Color? textColor;
  final Color? fadedColor;
  const TappableTextButton({
    super.key,
    required this.text,
    this.fontSize = 12,
    required this.onTap,
    this.fontWeight = FontWeight.w700,
    this.textColor,
    this.fadedColor,
  });

  @override
  State<TappableTextButton> createState() => TappableTextButtonState();
}

class TappableTextButtonState extends State<TappableTextButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: Text(
        widget.text,
        style: TextStyle(
          color: (_isPressed ? widget.fadedColor : widget.textColor),
          fontSize: widget.fontSize,
          fontWeight: widget.fontWeight,
          fontFamily: 'SFProDisplay',
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}
