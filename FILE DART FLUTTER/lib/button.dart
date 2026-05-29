import 'package:flutter/material.dart';

class HoverButton extends StatefulWidget {
  final String buttonText;
  final VoidCallback? onPressed;

  const HoverButton({Key? key, required this.buttonText, this.onPressed}) : super(key: key);

  @override
  _HoverButtonState createState() => _HoverButtonState();
}

class _HoverButtonState extends State<HoverButton> {
  bool _isHovering = false;
  bool _isPressed = false;

  void _onHover(bool isHovering) {
    setState(() {
      _isHovering = isHovering;
    });
  }

  void _onTapDown(TapDownDetails details) {
    setState(() {
      _isPressed = true;
    });
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
  }

  void _onTapCancel() {
    setState(() {
      _isPressed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: (details) {
          _onTapUp(details);
          if (widget.onPressed != null) {
            widget.onPressed!();
          }
        },
        onTapCancel: _onTapCancel,
        child: Container(
          width: 106,
          height: 35,
          decoration: BoxDecoration(
            color: _isPressed
                ? Color(0xFF4CAF50)
                : _isHovering
                    ? Color(0xFF4CAF50)
                    : Color(0xFFC7C7C7),
            borderRadius: BorderRadius.circular(20),
            boxShadow: _isPressed
                ? [BoxShadow(color: Colors.black26, offset: Offset(2, 2), blurRadius: 5)]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            widget.buttonText,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _isPressed || _isHovering ? Color(0xFFFFFFFF) : Color(0x66000000), // Warna teks
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
