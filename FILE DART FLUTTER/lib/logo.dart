import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 163,
      height: 56,
      child: Stack(
        children: <Widget>[
          Positioned(
            top: -110,
            left: 217,
            child: Container(
              width: 383,
              height: 110,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/Leaf.png'),
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Aggr',
                    style: TextStyle(
                      color: Color(0xFFFFFFFF),
                      fontFamily: 'Montserrat Alternates',
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Container(
                      margin: EdgeInsets.only(left: 2.0),
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/Sprout.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 22,
            left: 0,
            child: Text(
              'Recommender',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: Color(0xFF4CAF50),
                fontFamily: 'Montserrat Alternates',
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
