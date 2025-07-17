import 'package:flutter/material.dart';
import 'package:gaia_gov/features/un_section/views/widgets/bottom_sheet.dart';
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
          final currentSupportId = controller.currentSupportId.value;

          if (delegates.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.separated(
            itemCount: delegates.length,
            separatorBuilder:
                (_, __) => Divider(
                  height: 1,
                  thickness: 0.3,
                  color: ColorConst.greyColor,
                ),
            itemBuilder: (context, index) {
              final delegate = delegates[index];
              final delegateId = delegate['id'];
              final isLiked = currentSupportId == delegateId;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Like Button Area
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
                      child: GestureDetector(
                        onTap: () async {
                          final currentId = controller.currentSupportId.value;

                          if (currentId.isEmpty) {
                            // Direct vote without confirmation
                            await controller.voteForLeader(delegateId);
                          }
                          // If already voted for same leader, do nothing
                          else if (currentId == delegateId) {
                            print('Already voted this leader');
                          }
                          // If changing vote
                          else {
                            final currentLeader = controller.getLeaderById(
                              currentId,
                            );
                            final newLeader = delegate;

                            if (currentLeader != null) {
                              showSupportSwitchBottomSheet(
                                context: context,
                                currentLeader: currentLeader,
                                newLeader: newLeader,
                                onConfirm: () async {
                                  await controller.voteForLeader(delegateId);
                                },
                              );
                            }
                          }
                        },
                        child: Container(
                          width: mq.height * 0.04,
                          height: mq.width * 0.15,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color:
                                isLiked
                                    ? ColorConst.like
                                    : ColorConst.greyColor.withAlpha(
                                      (0.3 * 255).round(),
                                    ),
                          ),
                          child:
                              isLiked
                                  ? Icon(
                                    Icons.thumb_up,
                                    size: mq.width * 0.05,
                                    color: ColorConst.white,
                                  )
                                  : null,
                        ),
                      ),
                    ),
                  ),

                  // Delegate Card Area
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
              );
            },
          );
        }),
      ),
    );
  }
}
