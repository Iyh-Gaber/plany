import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:planly/core/utils/app_color.dart';
import 'package:planly/core/utils/text_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.text,required this.onPressed});

  final String text;
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.PrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      onPressed: () {},
      child: Text(
        text,
        style: getBodyTStyle(Color: AppColor.whiteColor),
      ),
    );
  }
}
