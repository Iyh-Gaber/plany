import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:planly/Feature/auth/login_page.dart';
import 'package:planly/core/utils/app_color.dart';
import 'package:planly/core/utils/text_style.dart';
import 'package:planly/core/widgets/custom_button.dart';



class UpLoading extends StatefulWidget {
  const UpLoading({super.key});

  @override
  State<UpLoading> createState() => _UpLoadingState();
}
String? path;
class _UpLoadingState extends State<UpLoading> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(actions: [ElevatedButton(onPressed: () { 
        Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => LoginPage(),) );
       },
      child: Text('Skip', style: getSmallStyle()))]),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 88,
                  backgroundImage: (path != null)
                      ? FileImage(File(path!)) as ImageProvider
                      : NetworkImage(
                          'https://img.magnific.com/premium-vector/smart-plan-logo-design-templates_24599-605.jpg?semt=ais_hybrid&w=740&q=80'),
                ),
                Gap(20),
                SizedBox(
                    width: 250,
                    child: CustomButton(
                      text: 'UnLoad From Camera',
                      onPressed: () {
                        uploadFromCamera();
                      },
                    )),
                SizedBox(
                    width: 250,
                    child: CustomButton(
                      text: 'UnLoad From Gallery',
                      onPressed: () {
                        uploadFromGallery();
                      },
                    )),
                Gap(10),
                Divider(
                  color: AppColor.PrimaryColor,
                  thickness: 1,
                  endIndent: 20,
                  indent: 20,
                ),
                Gap(10),
                TextFormField(
                  decoration: InputDecoration(
                    hintText:'Enter your name' ,
                 
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColor.redColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColor.redColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColor.PrimaryColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AppColor.PrimaryColor),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  uploadFromCamera() async {
    var pickedImage = await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedImage != null) {
      setState(() {
        path = pickedImage.path;
      });
    }
  }

  uploadFromGallery() async {
    var pickedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      setState(() {
        path = pickedImage.path;
      });
    }
  }
}
