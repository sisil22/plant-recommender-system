import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NumericTextField extends StatefulWidget {
  final String labelText;
  final TextEditingController? controller;
  final bool isEnabled;
  final bool isReadOnly;
  final bool showAlwaysLabel;

  NumericTextField({
    Key? key,
    required this.labelText,
    this.controller,
    this.isEnabled = true,
    this.isReadOnly = false,
    this.showAlwaysLabel = false,
  }) : super(key: key);

  @override
  _NumericTextFieldState createState() => _NumericTextFieldState();
}

class _NumericTextFieldState extends State<NumericTextField> {
  bool _isFocused = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Focus(
        onFocusChange: (isFocused) => setState(() => _isFocused = isFocused),
        child: Container(
          width: 320,
          height: 52,
          child: TextField(
            controller: widget.controller,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*$')),
            ],
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              color: Colors.white,
            ),
            enabled: widget.isEnabled,
            readOnly: widget.isReadOnly,
            decoration: InputDecoration(
              labelText: _isFocused || widget.showAlwaysLabel
                  ? widget.labelText
                  : null,
              floatingLabelBehavior: widget.showAlwaysLabel
                  ? FloatingLabelBehavior.always
                  : (_isFocused
                      ? FloatingLabelBehavior.always
                      : FloatingLabelBehavior.never),
              floatingLabelStyle: TextStyle(
                color: _isFocused || widget.showAlwaysLabel
                    ? Color(0xFF4CAF50)
                    : Colors.transparent,
                fontSize: (_isFocused || widget.showAlwaysLabel) ? 18 : 16,
              ),
              labelStyle: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
              hintText: _isFocused ? null : widget.labelText,
              hintStyle: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontFamily: 'Inter',
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Color(0xFFA0A0A0), width: 1.0),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(
                  color: _isHovered ? Colors.white : Color(0xFFA0A0A0),
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Color(0xFF4CAF50), width: 1.0),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
