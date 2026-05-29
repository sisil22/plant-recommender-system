import 'package:flutter/material.dart';
import 'recommendation_menu.dart';
import 'maps_menu.dart';

class MenuWidget extends StatefulWidget {
  final double width;
  final VoidCallback onCloseMenu;

  MenuWidget({Key? key, required this.width, required this.onCloseMenu}) : super(key: key);

  @override
  _MenuWidgetState createState() => _MenuWidgetState();
}

class _MenuWidgetState extends State<MenuWidget> {
  bool _isHoveringRecommendation = false;
  bool _isRecommendationActive = false;

  bool _isHoveringMaps = false;
  bool _isMapsActive = false;

  void _navigateToRecommendationPage(BuildContext context) {
    widget.onCloseMenu();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RecommendationMenu()),
    ).then((_) {
      setState(() {
        _isRecommendationActive = true;
        _isMapsActive = false;
      });
    });
  }

  void _navigateToMapsPage(BuildContext context) {
    widget.onCloseMenu();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MapsMenu()),
    ).then((_) {
      setState(() {
        _isMapsActive = true;
        _isRecommendationActive = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: 120,
      decoration: BoxDecoration(
        color: Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Menu Recommendations
            GestureDetector(
              onTap: () => _navigateToRecommendationPage(context),
              onTapDown: (_) => setState(() => _isHoveringRecommendation = true),
              onTapCancel: () => setState(() => _isHoveringRecommendation = false),
              onTapUp: (_) => setState(() => _isHoveringRecommendation = false),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_isHoveringRecommendation || _isRecommendationActive)
                    Container(
                      width: 246,
                      height: 30,
                      decoration: BoxDecoration(
                        color: _isRecommendationActive ? Colors.green.withOpacity(0.3) : Colors.black.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      'Recommendations',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: (_isRecommendationActive || _isHoveringRecommendation) ? Color(0xFF4CAF50) : Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 0),
            // Menu Maps
            GestureDetector(
              onTap: () => _navigateToMapsPage(context),
              onTapDown: (_) => setState(() => _isHoveringMaps = true),
              onTapCancel: () => setState(() => _isHoveringMaps = false),
              onTapUp: (_) => setState(() => _isHoveringMaps = false),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_isHoveringMaps || _isMapsActive)
                    Container(
                      width: 246,
                      height: 30,
                      decoration: BoxDecoration(
                        color: _isMapsActive ? Colors.green.withOpacity(0.3) : Colors.black.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Text(
                      'Maps',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: (_isMapsActive || _isHoveringMaps) ? Color(0xFF4CAF50) : Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
