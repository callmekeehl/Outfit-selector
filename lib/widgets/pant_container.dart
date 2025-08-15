import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PantContainer extends StatelessWidget {
  final String image;
  const PantContainer({
    Key? key,
    required this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
                  height: 300.h,
                  width: 250.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.r),
                    color: Colors.transparent,
                    image: DecorationImage(image: AssetImage(image))
                  ),
                );
  }
}