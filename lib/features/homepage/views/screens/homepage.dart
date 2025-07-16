import 'package:flutter/material.dart';
import 'package:gaia_gov/features/homepage/views/widgets/grid_card.dart';
import 'package:gaia_gov/utils/components/texts/app_text.dart';
import 'package:gaia_gov/utils/constants/color_const.dart';
import 'package:gaia_gov/utils/constants/image_const.dart';
import 'package:gaia_gov/utils/routes/route_constant.dart';
import 'package:go_router/go_router.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: ColorConst.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Image.asset(ImageConst.appBar, height: mq.width * .1),
        centerTitle: true,
      ),
      floatingActionButton: Icon(Icons.error_outline, size: mq.width * .12),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: mq.width * 0.04),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: mq.height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: mq.width * .1),
                  MyMontserratText(
                    text: 'AH',
                    fontSize: mq.width * .037,
                    fontWeight: FontWeight.w600,
                  ),
                  MyMontserratText(
                    text: 'GOD',
                    fontSize: mq.width * .037,
                    fontWeight: FontWeight.w600,
                  ),
                  MyMontserratText(
                    text: 'O/F\nDEBATE',
                    fontSize: mq.width * .037,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: mq.height * 0.02),
              // Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 4,
                  mainAxisSpacing: mq.width * 0.025,
                  crossAxisSpacing: mq.width * 0.025,
                  childAspectRatio: 0.75,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: MyMontserratText(
                        text: 'UN',
                        textAlign: TextAlign.center,
                        fontSize: mq.width * .027,
                        color: ColorConst.greyColor,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        context.push(AppRoutes.unSection);
                      },
                      child: Container(
                        width: mq.width * .25,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(mq.width * .05),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(mq.width * .02),
                          child: Image.network(
                            'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    GridCard(
                      icon: Image.asset(
                        ImageConst.unGov,
                        height: mq.height * .055,
                      ),
                      title: "UN Gov",
                    ),
                    GridCard(title: "UN Debate\nItem"),
                    Align(
                      alignment: Alignment.center,
                      child: MyMontserratText(
                        text: 'FED',
                        textAlign: TextAlign.center,
                        fontSize: mq.width * .027,
                        color: ColorConst.greyColor,
                      ),
                    ),
                    GridCard(
                      icon: Image.asset(
                        ImageConst.addIcon,
                        height: mq.height * .035,
                      ),
                      title: "To Develop\nPlease Select",
                    ),
                    GridCard(title: "Fed Gov"),
                    GridCard(title: "Fed Debate\nItem"),
                    Align(
                      alignment: Alignment.center,
                      child: MyMontserratText(
                        text: 'STATE',
                        textAlign: TextAlign.center,
                        fontSize: mq.width * .027,
                        color: ColorConst.greyColor,
                      ),
                    ),
                    GridCard(
                      icon: Image.asset(
                        ImageConst.addIcon,
                        height: mq.height * .035,
                      ),
                      title: "To Develop\nPlease Select",
                    ),
                    GridCard(title: "State Gov"),
                    GridCard(title: "State Debate\nItem"),
                    Align(
                      alignment: Alignment.center,
                      child: MyMontserratText(
                        text: 'MUNI',
                        textAlign: TextAlign.center,
                        fontSize: mq.width * .027,
                        color: ColorConst.greyColor,
                      ),
                    ),
                    GridCard(
                      icon: Image.asset(
                        ImageConst.addIcon,
                        height: mq.height * .035,
                      ),
                      title: "To Develop\nPlease Select",
                    ),
                    GridCard(title: "Muni Gov"),
                    GridCard(title: "Municipal\nDebate Item"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
