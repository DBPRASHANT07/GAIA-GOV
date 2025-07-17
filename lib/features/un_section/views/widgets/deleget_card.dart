import 'package:flutter/material.dart';
import 'package:gaia_gov/features/un_section/views/widgets/graph_painter.dart';
import 'package:gaia_gov/utils/components/texts/app_text.dart';
import 'package:gaia_gov/utils/constants/color_const.dart';
import 'package:gaia_gov/utils/constants/image_const.dart';

class DelegateCard extends StatelessWidget {
  final String name;
  final String position;
  final String country;
  final String imageUrl;
  final VoidCallback? onViewDetails;
  final List<int> votes;

  const DelegateCard({
    super.key,
    required this.name,
    required this.position,
    required this.country,
    required this.imageUrl,
    this.onViewDetails,
    required this.votes,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return Container(
      height: mq.width * .4,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      padding: EdgeInsets.symmetric(horizontal: mq.width * 0.03),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Profile Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              imageUrl,
              height: mq.width * 0.25,
              width: mq.width * 0.25,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: mq.width * 0.03),

          // Name, position, country, View Details
          SizedBox(
            width: mq.width * .3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                MyMontserratText(
                  text: name,
                  fontSize: mq.width * .039,
                  color: ColorConst.primaryBlack,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                ),
                SizedBox(height: mq.width * .015),
                MyMontserratText(
                  text: position,
                  fontSize: mq.width * .027,
                  color: ColorConst.primaryBlack2,
                  fontWeight: FontWeight.w500,
                ),
                MyMontserratText(
                  text: country,
                  fontSize: mq.width * .027,
                  color: ColorConst.primaryBlack2,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: mq.width * .01),

                GestureDetector(
                  onTap: onViewDetails,
                  child: MyMontserratText(
                    text: 'View Details',
                    fontSize: mq.width * .027,
                    color: ColorConst.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: mq.width * 0.1),

          // Graph section (bars)
          SizedBox(
            width: mq.width * 0.75,
            height: mq.width * 0.23,
            child: CustomPaint(painter: GraphPainter(votes: votes)),
          ),
          SizedBox(
            width: mq.width * 0.3,
            height: mq.width * 0.15,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Image.asset(
                  ImageConst.blog,
                  height: mq.width * .09,
                  width: mq.width * .09,
                ),
                MyMontserratText(
                  text: 'Blog',
                  fontSize: mq.width * .027,
                  color: ColorConst.greyColor,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// delegate_card.dart
