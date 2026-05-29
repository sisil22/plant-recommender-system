import 'package:flutter/material.dart';
import 'dart:math' as math;

class MobileMenuWidget extends StatefulWidget {
  final bool isMenuOpen;
  final VoidCallback onMenuToggle;

  MobileMenuWidget({required this.isMenuOpen, required this.onMenuToggle});

  @override
  _MobileMenuWidgetState createState() => _MobileMenuWidgetState();
}

class _MobileMenuWidgetState extends State<MobileMenuWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onMenuToggle,
      child: AnimatedSwitcher(
        duration: Duration(milliseconds: 400),
        switchInCurve: Curves.easeInOut,
        switchOutCurve: Curves.easeInOut,
        child: widget.isMenuOpen
            ? CloseIcon(key: UniqueKey())
            : HamburgerIcon(key: UniqueKey()),
      ),
    );
  }
}

class HamburgerIcon extends StatelessWidget {
  const HamburgerIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 19,
      child: Stack(
        children: <Widget>[
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              width: 28,
              height: 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Color.fromRGBO(217, 217, 217, 1),
              ),
            ),
          ),
          Positioned(
            top: 8,
            left: 0,
            child: Container(
              width: 28,
              height: 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Color.fromRGBO(217, 217, 217, 1),
              ),
            ),
          ),
          Positioned(
            top: 16,
            left: 0,
            child: Container(
              width: 28,
              height: 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Color.fromRGBO(217, 217, 217, 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CloseIcon extends StatelessWidget {
  const CloseIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      child: Stack(
        children: <Widget>[
          Positioned(
            top: 12,
            left: 0,
            child: Transform.rotate(
              angle: 45 * (math.pi / 180),
              child: Container(
                width: 28,
                height: 3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Color.fromRGBO(76, 175, 80, 1),
                ),
              ),
            ),
          ),
          Positioned(
            top: 12,
            left: 0,
            child: Transform.rotate(
              angle: -45 * (math.pi / 180),
              child: Container(
                width: 28,
                height: 3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Color.fromRGBO(76, 175, 80, 1),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}