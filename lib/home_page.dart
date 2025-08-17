import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:switchtest/widgets/pant_container.dart';
import 'package:switchtest/widgets/shirt_container.dart';
import 'package:switchtest/widgets/shoe_container.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

}

class _HomePageState extends State<HomePage> {

  List<String> _shirts = [
    "assets/images/shirt1.png",
    "assets/images/shirt2.webp",
    "assets/images/shirt3.png"
  ];

  List<String> _pants = [
    "assets/images/pant2.png",
    "assets/images/pant3.png",
    "assets/images/pant4.png"
  ];

  List<String> _shoes = [
    "assets/images/shoe1.png",
    "assets/images/shoe2.png",
    "assets/images/shoe3.png"
  ];

  int _shirtIndex = 0;
  int _pantIndex = 0;
  int _shoeIndex = 0;

  void _nextShirt() {
    setState(() {
      _shirtIndex = (_shirtIndex + 1) % _shirts.length;
    });
  }

  void _previousShirt() {
    setState(() {
      _shirtIndex = (_shirtIndex - 1 + _shirts.length) % _shirts.length;
    });
  }

  void _nextPant() {
    setState(() {
      _pantIndex = (_pantIndex + 1) % _pants.length;
    });
  }

  void _previousPant() {
    setState(() {
      _pantIndex = (_pantIndex - 1 + _pants.length) % _pants.length;
    });
  }

  void _nextShoe() {
    setState(() {
      _shoeIndex = (_shoeIndex + 1) % _shoes.length;
    });
  }

  void _previousShoe() {
    setState(() {
      _shoeIndex = (_shoeIndex - 1 + _shoes.length) % _shoes.length;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Quick", style: TextStyle(color: Colors.purple, fontSize: 30.sp, fontWeight: FontWeight.bold),),
            Text("Buy", style: TextStyle(color: Colors.orange, fontSize: 30.sp, fontWeight: FontWeight.bold),)
          ],
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(onPressed: _previousShirt, icon: Icon(Icons.arrow_back_ios, color: Colors.deepOrange, size: 40.r,)),
                ShirtContainer(image: _shirts[_shirtIndex],),
                IconButton(onPressed: _nextShirt, icon: Icon(Icons.arrow_forward_ios, color: Colors.deepOrange, size: 40.r,))

              ],
            ),
            SizedBox(height: 20.h,),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(onPressed: _previousPant, icon: Icon(Icons.arrow_back_ios, color: Colors.deepOrange, size: 40.r,)),
                PantContainer(
                  image: _pants[_pantIndex],
                ),
                IconButton(onPressed: _nextPant, icon: Icon(Icons.arrow_forward_ios, color: Colors.deepOrange, size: 40.r,))

              ],
            ),
            SizedBox(height: 20.h,),
             Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButton(onPressed: _previousShoe, icon: Icon(Icons.arrow_back_ios, color: Colors.deepOrange, size: 40.r,)),
                ShoeContainer(image: _shoes[_shoeIndex],),
                IconButton(onPressed: _nextShoe, icon: Icon(Icons.arrow_forward_ios, color: Colors.deepOrange, size: 40.r,))

              ],
            )
          ],
        ),
      ),
    );
  }
}