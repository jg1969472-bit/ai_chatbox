import "package:flutter/material.dart";

class ImageFilterPage extends StatelessWidget {
  final String imageUrl;
  const ImageFilterPage({super.key,required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final bool islight = (Theme.of(context).brightness == Brightness.light)
        ? true
        : false;

    return ColorFiltered(
      colorFilter: islight
          ? ColorFilter.mode(Color(0xFFF8F7F2), BlendMode.multiply)
          : ColorFilter.matrix([
              -0.81,0,0,0,
              226, 0,-0.80,0,0,
              232,0,0,-0.77,0,
              240,0,0,0,1,0,
            ]),

      child: Image.asset(imageUrl, width: 200),
    );
  }
}
