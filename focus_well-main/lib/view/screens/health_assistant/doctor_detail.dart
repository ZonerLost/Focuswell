import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/screens/health_assistant/book_appointment.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class DoctorDetail extends StatelessWidget {
  const DoctorDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Doctor Details'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          Container(
            decoration: BoxDecoration(
              color: kPrimaryColor,
              boxShadow: [
                BoxShadow(
                  color: kTertiaryColor.withValues(alpha: .16),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonImageView(
                      height: 80,
                      width: 80,
                      radius: 100,
                      url: dummyImg,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MyText(
                            text: 'Dr. Sarah Chen',
                            size: 18,
                            weight: FontWeight.w600,
                            paddingBottom: 4,
                          ),
                          MyText(
                            text: 'Specialist on Allergists',
                            size: 14,
                            color: kQuaternaryColor,
                            paddingBottom: 8,
                          ),
                          RatingBarIndicator(
                            rating: 4.0,
                            itemBuilder: (context, index) {
                              return Image.asset(
                                Assets.imagesRated,
                                height: 16,
                              );
                            },
                            itemPadding: EdgeInsets.only(right: 8),
                            unratedColor: kQuaternaryColor,
                            itemCount: 5,
                            itemSize: 16.0,
                            direction: Axis.horizontal,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: MyText(
                        text: 'Bio',
                        weight: FontWeight.w600,
                        size: 18,
                      ),
                    ),
                    Image.asset(Assets.imagesCost, height: 24),
                    SizedBox(width: 10),
                    Column(
                      spacing: 4,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyText(text: 'COST', size: 12, color: kQuaternaryColor),
                        MyText(text: '\$ 0.80/min', size: 12),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                MyText(
                  text:
                      'Lorem ipsum dolor sit amet consectetur. Donec eu aenean consectetur laoreet neque placerat est eu id. Libero cursus ornare aliquam molestie consequat habitant. Venenatis massa non bibendum et metus viverra. Suspendisse tempus dolor sed amet porta sed lobortis quis velit. Condimentum vel viverra in quis pharetra blandit aliquam velit ipsum. Ipsum nec pulvinar dignissim amet sed. Arcu nunc volutpat leo vel volutpat massa quis curabitur sit. Tristique tristique amet ut morbi maecenas congue blandit urna. Nisl imperdiet odio nec donec nisl eu purus ut.',
                  size: 13,
                  lineHeight: 1.5,
                  color: kQuaternaryColor,
                  paddingBottom: 16,
                ),
                Row(
                  spacing: 8,
                  children: [
                    ...[
                      {'value': '878+', 'label': 'Patients'},
                      {'value': '1k+', 'label': 'Appointments'},
                      {'value': '5+', 'label': 'Years of'},
                    ].map(
                      (item) => Expanded(
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            color: kPrimaryColor,
                            boxShadow: [
                              BoxShadow(
                                color: kTertiaryColor.withValues(alpha: .16),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: EdgeInsets.all(8),
                          child: Column(
                            spacing: 4,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MyText(
                                text: item['value']!,
                                size: 18,
                                weight: FontWeight.w600,
                                maxLines: 1,
                                color: kSecondaryColor,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              MyText(
                                text: item['label']!,
                                size: 11,
                                weight: FontWeight.w500,
                                maxLines: 1,
                                color: kSecondaryColor,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          buttonText: 'Book Appointment',
          onTap: () {
            Get.to(() => BookAppointment());
          },
        ),
      ),
    );
  }
}
