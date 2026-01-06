import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: SizedBox.shrink(),
      leadingWidth: 0,
      title: Row(
        children: [
          SvgPicture.asset("images/svg/Vector.svg", color: Colors.black),
          Gap(10),
          Text(
            "61 Hopper street..",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          Gap(10),
          Icon(
            Icons.keyboard_arrow_down_outlined,
            color: Colors.black,
            size: 30,
          ),
          Spacer(),
          SvgPicture.asset("images/svg/Icons.svg", color: Colors.black),
          Gap(50),
        ],
      ),
    );
  }
}
