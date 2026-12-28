import 'package:flutter/material.dart';
import 'package:shop_app/widgets/product_image.dart';

class ImageSwipe extends StatefulWidget {
  final List imageList;
  const ImageSwipe({super.key, required this.imageList});

  @override
  State<ImageSwipe> createState() => _ImageSwipeState();
}

class _ImageSwipeState extends State<ImageSwipe> {
  int _selectedPage = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400.0,
      child: Stack(
        children: [
          PageView(
            onPageChanged: (index) {
              setState(() {
                _selectedPage = index;
              });
            },
            children: [
              for (var i = 0; i < widget.imageList.length; i++)
                ProductImage("${widget.imageList[i]}"),
            ],
          ),
          Positioned(
            bottom: 20.0,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < widget.imageList.length; i++)
                  AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    margin: EdgeInsets.symmetric(horizontal: 5.0),
                    width: _selectedPage == i ? 35.0 : 10.0,
                    height: 10.0,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
