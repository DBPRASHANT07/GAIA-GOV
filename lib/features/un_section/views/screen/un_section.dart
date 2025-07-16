import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gaia_gov/features/un_section/controller/un_section_controller.dart';
import 'package:gaia_gov/features/un_section/views/widgets/deleget_card.dart';
import 'package:gaia_gov/utils/constants/color_const.dart';

class UnSection extends StatelessWidget {
  const UnSection({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    final controller = Get.put(UnSectionController());

    return Scaffold(
      appBar: AppBar(title: const Text("UN"), leading: const BackButton()),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Obx(() {
          final delegates = controller.leaders;

          if (delegates.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: delegates.length,
            itemBuilder: (context, index) {
              final delegate = delegates[index];

              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Conditionally show like button or gray placeholder
                      Container(
                        width: mq.width * 0.12,
                        height: mq.width * 0.4,
                        decoration: BoxDecoration(
                          border: Border(
                            right: BorderSide(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Center(
                          child:
                              index == 0
                                  ? Container(
                                    width: mq.height * .04,
                                    height: mq.width * .15,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ColorConst.like,
                                    ),
                                    child: Icon(
                                      Icons.thumb_up,
                                      size: mq.width * .05,
                                      color: ColorConst.white,
                                    ),
                                  )
                                  : Container(
                                    width: mq.height * .04,
                                    height: mq.width * .15,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ColorConst.greyColor.withAlpha(
                                        (.3 * 255).round(),
                                      ),
                                    ),
                                  ),
                        ),
                      ),

                      // Delegate card (horizontal scrollable)
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DelegateCard(
                            name: delegate['name'] ?? '',
                            position: delegate['position'] ?? '',
                            country: delegate['country'] ?? '',
                            imageUrl: delegate['imageUrl'] ?? '',
                            votes: delegate['votes'] ?? [],
                            onViewDetails: () {},
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    height: 1,
                    thickness: 0.3,
                    color: ColorConst.greyColor,
                  ),
                ],
              );
            },
          );
        }),
      ),
    );
  }
}
