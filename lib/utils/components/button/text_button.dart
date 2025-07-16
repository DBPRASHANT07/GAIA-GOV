import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReusableButton extends StatelessWidget {
  final Function()? onTap;
  final double height;
  final double width;
  final String text;
  final Color textColor;
  final double borderRadius;
  final TextStyle? textStyle;
  final bool isEnable;
  final Widget? iconImage;
  final double? fontSize;
  final FontWeight? fontWeight;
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
          color: isEnable ? Colors.green : Colors.grey,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconImage ?? SizedBox.shrink(),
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
