import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReusableButton extends StatelessWidget {
  final Function()? onTap;
  final double height;
  final double width;
  final String text;
  final Color textColor;
  final Color? backgroundColor;
  final double borderRadius;
  final TextStyle? textStyle;
  final bool isEnable;
  final Widget? iconImage;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Widget? child;

  const ReusableButton({
    super.key,
    required this.onTap,
    required this.height,
    required this.width,
    required this.text,
    required this.textColor,
    this.borderRadius = 50.0,
    this.textStyle,
    required this.isEnable,
    this.iconImage,
    this.fontSize,
    this.fontWeight,
    this.backgroundColor,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: isEnable ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        decoration: BoxDecoration(
          color:
              isEnable
                  ? (backgroundColor ?? Colors.green)
                  : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconImage != null) iconImage!,
            if (child != null)
              child!
            else
              Text(
                text,
                style:
                    textStyle ??
                    GoogleFonts.montserrat(
                      color: textColor,
                      fontWeight: fontWeight ?? FontWeight.w600,
                      fontSize: fontSize ?? mq.width * .038,
                    ),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}

class ReusableButton2 extends StatelessWidget {
  final VoidCallback onTap; // Function to execute when tapped
  final double height; // Button height
  final double width; // Button width
  final String text; // Button text
  final Color backgroundColor; // Background color
  final Color textColor; // Text color
  final double borderRadius; // Border radius
  final TextStyle? textStyle; // Optional text style
  final BorderSide? borderSide; // Optional border style
  final FontWeight? fontWeight;
  final double? fontSize;

  const ReusableButton2({
    super.key,
    required this.onTap,
    required this.height,
    required this.width,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius = 50.0,
    this.textStyle,
    this.borderSide,
    this.fontWeight,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          border:
              borderSide != null
                  ? Border.fromBorderSide(borderSide!)
                  : Border.all(color: backgroundColor, width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Text(
          text,
          style:
              textStyle ??
              GoogleFonts.montserrat(
                color: textColor,
                fontWeight: fontWeight ?? FontWeight.w600,
                fontSize: fontSize ?? mq.width * .038,
              ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
