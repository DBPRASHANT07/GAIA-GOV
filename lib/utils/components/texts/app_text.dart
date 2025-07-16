import 'package:flutter/material.dart';
import 'package:gaia_gov/utils/constants/color_const.dart';
import 'package:google_fonts/google_fonts.dart';

class MyMontserratText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final Color? decorationColor;
  final TextOverflow? overflow;

  const MyMontserratText({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
    this.decorationColor,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.montserrat(
        fontSize: fontSize ?? width * 0.065,
        fontWeight: fontWeight ?? FontWeight.w700,
        fontStyle: FontStyle.normal,
        color: color ?? ColorConst.black,
        height: height ?? (heights > 650 ? heights / 600 : heights / 600),
        decoration: textDecoration ?? TextDecoration.none,
        decorationColor: color ?? ColorConst.black,
      ),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 2,
      overflow: overflow ?? TextOverflow.ellipsis,
    );
  }
}
