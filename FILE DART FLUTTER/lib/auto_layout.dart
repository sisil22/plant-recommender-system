import 'package:flutter/material.dart';
import 'mobile_menu.dart';
import 'logo.dart';
import 'menu.dart';

class AutoLayout extends StatefulWidget {
  @override
  _AutoLayoutState createState() => _AutoLayoutState();
}

class _AutoLayoutState extends State<AutoLayout> {
  OverlayEntry? _overlayEntry;
  bool isMenuOpen = false;
  double menuWidth = 326;

OverlayEntry _createOverlayEntry() {
  return OverlayEntry(
    builder: (context) => GestureDetector(
      onTap: () {
        _closeMenu();
      },
      child: Material(
        color: Colors.transparent,
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: menuWidth,
            height: 139,
            margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 65),
            child: MenuWidget(
              width: menuWidth,
              onCloseMenu: _closeMenu,
            ),
          ),
        ),
      ),
    ),
  );
}


  void _openMenu() {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() {
      isMenuOpen = true;
    });
  }

  void _closeMenu() {
    _overlayEntry?.remove();
    setState(() {
      isMenuOpen = false;
    });
  }

  void _toggleMenu() {
    if (isMenuOpen) {
      _closeMenu();
    } else {
      _openMenu();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 410,
      height: 90,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 12, left: 16, right: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          LogoWidget(),
          MobileMenuWidget(
            isMenuOpen: isMenuOpen,
            onMenuToggle: _toggleMenu,
          ),
        ],
      ),
    );
  }
}
