import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DesktopBase extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 200.w,
            color: Colors.grey[200],
            child: Column(
              children: [
                ListTile(title: Text('Menu Item 1')),
                ListTile(title: Text('Menu Item 2')),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: Center(child: Text('Main Content Area')),
            ),
          ),
        ],
      ),
    );
  }
}
