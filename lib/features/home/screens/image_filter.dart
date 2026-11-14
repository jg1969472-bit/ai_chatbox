import "package:flutter/material.dart";

class ImageFilterPage extends StatelessWidget {
  const ImageFilterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ColorFiltered(/* colorFilter: ColorFilter.matrix( [
  -0.81, 0,     0,     0, 226, 
   0,   -0.80,  0,     0, 232, 
   0,    0,    -0.77,  0, 240, 
   0,    0,     0,     1, 0,
]), */colorFilter: ColorFilter.mode( Color(0xFFF8F7F2), BlendMode.multiply),

child: Image.asset("assets/images/textimage.png",width : 200));
   
  }
}