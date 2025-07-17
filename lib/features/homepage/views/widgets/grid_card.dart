import 'package:flutter/material.dart';
import 'package:gaia_gov/utils/components/texts/app_text.dart';
import 'package:gaia_gov/utils/constants/color_const.dart';

class GridCard extends StatelessWidget {
  final Widget? icon;
  final String? title;
  final VoidCallback? onTap;

  const GridCard({super.key, this.icon, this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('This functionality has not been implemented yet.'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        width: mq.width * .25,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(mq.width * .02),
          border: Border.all(
            width: mq.width * .0005,
            color: ColorConst.greyColor,
          ),
        ),
        child: SizedBox.expand(
          child: Padding(
            padding: EdgeInsets.all(mq.width * 0.02),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) icon!,
                SizedBox(height: mq.height * 0.015),
                title != null
                    ? MyMontserratText(
                      text: title!,
                      fontSize: mq.width * .024,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.center,
                    )
                    : SizedBox.shrink(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
