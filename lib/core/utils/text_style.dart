import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

TextStyle getTileStyle({
 Color? Color,
 double ? fontSize,
FontWeight? fontWeight,
String? fontFamily,

}) {
  return TextStyle(
color: Colors.grey,
fontSize: 18,
fontWeight:fontWeight?? FontWeight.normal,
fontFamily: 'Poppins'

  );
}

TextStyle getBodyTStyle({
 Color? Color,
 double ? fontSize,
FontWeight? fontWeight,
String? fontFamily,

}) {
  return TextStyle(
color: Colors.black,
fontSize: 16,
fontWeight:fontWeight?? FontWeight.normal,
fontFamily: 'Poppins'

  );
}


TextStyle getSmallStyle({
 Color? Color,
 double ? fontSize,
FontWeight? fontWeight,
String? fontFamily,

}) {
  return TextStyle(
color: Colors.black,
fontSize: 14,
fontWeight:fontWeight?? FontWeight.normal,
fontFamily: 'Poppins'

  );
}
