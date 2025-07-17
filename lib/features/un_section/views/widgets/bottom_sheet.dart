// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:gaia_gov/features/un_section/controller/un_section_controller.dart';
import 'package:gaia_gov/utils/components/button/text_button.dart';
import 'package:gaia_gov/utils/components/texts/app_text.dart';
import 'package:gaia_gov/utils/constants/color_const.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

void showSupportSwitchBottomSheet({
  required BuildContext context,
  required Map<String, dynamic> currentLeader,
  required Map<String, dynamic> newLeader,
  required Future<void> Function() onConfirm,
}) {
  var mq = MediaQuery.of(context).size;
  final controller = Get.find<UnSectionController>();

  showModalBottomSheet(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.white,
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyMontserratText(
              text: "Action",
              fontSize: mq.width * .055,
              color: ColorConst.sheltonBlack,
              fontWeight: FontWeight.w700,
            ),
            Divider(color: ColorConst.greyColor, thickness: mq.width * .001),
            SizedBox(height: mq.width * .01),
            MyMontserratText(
              text: "Do you want to move your support?",
              fontSize: mq.width * .041,
              color: ColorConst.sheltonBlack,
              fontWeight: FontWeight.w600,
            ),

            SizedBox(height: mq.width * .02),

            _buildLeaderCard(context, currentLeader, isNew: false),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Icon(Icons.arrow_downward, color: Colors.red),
            ),

            _buildLeaderCard(context, newLeader, isNew: true),

            SizedBox(height: mq.width * .2),

            Row(
              children: [
                Expanded(
                  child: Obx(() {
                    final isLoading = controller.isVoting.value;

                    return ReusableButton(
                      onTap:
                          isLoading
                              ? null
                              : () async {
                                await onConfirm();
                                context.pop();
                              },
                      height: mq.width * .13,
                      width: mq.width * .4,
                      text: isLoading ? '' : 'Yes',
                      textColor: ColorConst.white,
                      isEnable: !isLoading,
                      backgroundColor: ColorConst.blue,
                      borderRadius: mq.width * .025,
                      child:
                          isLoading
                              ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                              : null,
                    );
                  }),
                ),
                SizedBox(width: mq.width * .016),
                Expanded(
                  child: ReusableButton(
                    onTap: () {
                      context.pop();
                    },
                    height: mq.width * .13,
                    width: mq.width * .4,
                    text: 'NO',
                    textColor: ColorConst.black,
                    isEnable: false,
                    backgroundColor: ColorConst.greyButton,
                    borderRadius: mq.width * .025,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildLeaderCard(
  BuildContext context,
  Map<String, dynamic> leader, {
  bool isNew = false,
}) {
  var mq = MediaQuery.of(context).size;

  return Container(
    padding: EdgeInsets.all(mq.width * 0.03),
    height: mq.width * .28,
    width: mq.width * .88,
    margin: EdgeInsets.symmetric(horizontal: mq.width * 0.01),
    decoration: BoxDecoration(
      color: ColorConst.containerColor,
      borderRadius: BorderRadius.circular(mq.width * 0.02),
      border: isNew ? Border.all(color: ColorConst.red) : null,
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(mq.width * 0.015),
          child: Image.network(
            leader['imageUrl'] ?? '',
            width: mq.width * 0.22,
            height: mq.width * 0.23,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: mq.width * 0.03),
        SizedBox(
          width: mq.width * 0.3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              MyMontserratText(
                text: leader['name'],
                fontSize: mq.width * 0.039,
                fontWeight: FontWeight.w500,
                maxLines: 1,
                color: ColorConst.primaryBlack,
              ),
              SizedBox(height: mq.width * 0.01),
              MyMontserratText(
                text: leader['position'] ?? '',
                fontSize: mq.width * .027,
                color: ColorConst.primaryBlack2,
                fontWeight: FontWeight.w500,
              ),
              MyMontserratText(
                text: leader['country'] ?? '',
                fontSize: mq.width * .027,
                color: ColorConst.primaryBlack2,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
        const Spacer(),
        if (isNew)
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.green,
            ),
            padding: EdgeInsets.all(mq.width * 0.01),
            child: Icon(
              Icons.thumb_up,
              color: Colors.white,
              size: mq.width * 0.04,
            ),
          ),
      ],
    ),
  );
}
