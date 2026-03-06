import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/screens/goals_reminder/goals_reminder.dart';
import 'package:focus_well/view/screens/settings/help.dart';
import 'package:focus_well/view/screens/settings/payment_methods.dart';
import 'package:focus_well/view/screens/settings/stats_history.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Settings',
        actions: [
          Center(child: Image.asset(Assets.imagesNotification, height: 24)),
          SizedBox(width: 20),
        ],
      ),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: kGreyColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CommonImageView(
                  height: 48,
                  width: 48,
                  radius: 10,
                  url: dummyImg,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MyText(text: 'Ali', size: 16, weight: FontWeight.w600),
                      SizedBox(height: 4),
                      MyText(
                        text: 'Ali.Raza@gmail.com',
                        size: 12,
                        color: kQuaternaryColor,
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 25,
                  width: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: MyText(text: 'View', color: kPrimaryColor, size: 12),
                ),
              ],
            ),
          ),
          SizedBox(height: 30),
          MyText(text: 'Account Settings', size: 16, weight: FontWeight.w500),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kGreyColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              padding: AppSizes.ZERO,
              physics: BouncingScrollPhysics(),
              itemCount: 4,
              separatorBuilder: (context, index) => Container(
                height: 1,
                color: Color(0xffE8E8E8),
                margin: EdgeInsets.symmetric(vertical: 12),
              ),
              itemBuilder: (context, index) {
                final titles = [
                  'Stats & history',
                  'Payment Method',
                  'Goal & Reminder',
                  'Help',
                ];
                return _ProfileTile(
                  title: titles[index],
                  onTap: () {
                    switch (index) {
                      case 0:
                        Get.to(() => StatsHistory());
                        break;
                      case 1:
                        Get.to(() => PaymentMethods());
                        break;
                      case 2:
                        Get.to(() => GoalsReminder());
                        break;
                      case 3:
                        Get.to(() => Help());
                        break;
                    }
                  },
                );
              },
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _ProfileTile({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(child: MyText(text: title)),
          Image.asset(Assets.imagesArrowNextRounded, height: 20),
        ],
      ),
    );
  }
}
