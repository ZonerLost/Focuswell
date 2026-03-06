import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/screens/health_assistant/doctor_detail.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class AnalyzeSymptoms extends StatelessWidget {
  const AnalyzeSymptoms({super.key});

  @override
  Widget build(BuildContext context) {
    final PageController _pageController = PageController(
      viewportFraction: 0.92,
    );
    return Scaffold(
      appBar: simpleAppBar(title: 'Health Assistant'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.VERTICAL,
        physics: BouncingScrollPhysics(),
        children: [
          MyText(
            text: 'Own Physician',
            weight: FontWeight.w600,
            size: 18,
            paddingLeft: 20,
          ),
          SizedBox(
            height: 180,
            child: PageView.builder(
              itemCount: 3,
              controller: _pageController,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Get.to(() => DoctorDetail());
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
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
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CommonImageView(
                          height: 44,
                          width: 44,
                          radius: 100,
                          url: dummyImg,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              MyText(
                                text: 'Dr. Sarah Chen',
                                size: 16,
                                weight: FontWeight.w500,
                                paddingBottom: 4,
                                maxLines: 1,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                              MyText(
                                text: 'Family Medicine',
                                size: 14,
                                maxLines: 1,
                                textOverflow: TextOverflow.ellipsis,
                                color: kQuaternaryColor,
                                paddingBottom: 6,
                              ),
                              Row(
                                spacing: 4,
                                children: [
                                  RatingBarIndicator(
                                    rating: 4.0,
                                    itemBuilder: (context, index) {
                                      return Image.asset(
                                        Assets.imagesRating,
                                        height: 14,
                                      );
                                    },
                                    itemPadding: EdgeInsets.only(right: 3),
                                    unratedColor: kQuaternaryColor,
                                    itemCount: 5,
                                    itemSize: 14.0,
                                    direction: Axis.horizontal,
                                  ),
                                  MyText(
                                    text: '4.8 (120 reviews)',
                                    size: 12,
                                    maxLines: 1,
                                    textOverflow: TextOverflow.ellipsis,
                                    color: kQuaternaryColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 6),
                              Row(
                                spacing: 4,
                                children: [
                                  Image.asset(
                                    Assets.imagesMapType,
                                    height: 14,
                                    color: kQuaternaryColor,
                                  ),
                                  MyText(
                                    text: '3.5 miles',
                                    size: 14,
                                    color: kQuaternaryColor,
                                  ),
                                ],
                              ),
                              SizedBox(height: 12),
                              MyButton(
                                buttonText: 'Schedule',
                                onTap: () {},
                                height: 30,
                                textSize: 14,
                                weight: FontWeight.w400,
                                bgColor: kGreenColor2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(
            height: 24,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 3,
                effect: ExpandingDotsEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: kGreenColor2,
                  dotColor: kGreyColor5,
                ),
              ),
            ),
          ),
          Padding(
            padding: AppSizes.HORIZONTAL,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: AppSizes.VERTICAL,
                  child: Row(
                    children: [
                      Expanded(
                        child: MyText(
                          text: 'Nearby All Doctors',
                          weight: FontWeight.w600,
                          size: 18,
                        ),
                      ),
                      Container(
                        width: 92,
                        padding: EdgeInsets.all(4),
                        height: 40,
                        decoration: BoxDecoration(
                          color: kGreyColor5,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: List.generate(2, (index) {
                            final labels = [
                              Assets.imagesMapType,
                              Assets.imagesListType,
                            ];
                            final isSelected = index == 0;
                            return Expanded(
                              child: Container(
                                height: Get.height,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? kSecondaryColor
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Image.asset(
                                    labels[index],
                                    height: 16,
                                    color: isSelected
                                        ? kPrimaryColor
                                        : kTertiaryColor,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
                ...List.generate(3, (index) {
                  return GestureDetector(
                    onTap: () {
                      Get.to(() => DoctorDetail());
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Color(0xffFAFAFB),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CommonImageView(
                            height: 44,
                            width: 44,
                            radius: 100,
                            url: dummyImg,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: MyText(
                                        text: 'Dr. Sarah Chen',
                                        size: 16,
                                        weight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 70,
                                      child: MyButton(
                                        buttonText: 'Schedule',
                                        onTap: () {},
                                        height: 30,
                                        textSize: 12,
                                        weight: FontWeight.w500,
                                        bgColor: kGreenColor2,
                                      ),
                                    ),
                                  ],
                                ),
                                MyText(
                                  text: 'Family Medicine',
                                  size: 14,
                                  color: kQuaternaryColor,
                                  paddingBottom: 6,
                                ),
                                Row(
                                  spacing: 4,
                                  children: [
                                    RatingBarIndicator(
                                      rating: 4.0,
                                      itemBuilder: (context, index) {
                                        return Image.asset(
                                          Assets.imagesRating,
                                          height: 14,
                                        );
                                      },
                                      itemPadding: EdgeInsets.only(right: 3),
                                      unratedColor: kQuaternaryColor,
                                      itemCount: 5,
                                      itemSize: 14.0,
                                      direction: Axis.horizontal,
                                    ),
                                    MyText(
                                      text: '4.8 (120 reviews)',
                                      size: 12,
                                      color: kQuaternaryColor,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 6),
                                Row(
                                  spacing: 4,
                                  children: [
                                    Image.asset(
                                      Assets.imagesMapType,
                                      height: 14,
                                      color: kQuaternaryColor,
                                    ),
                                    MyText(
                                      text: '3.5 miles',
                                      size: 14,
                                      color: kQuaternaryColor,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          MyText(
            paddingTop: 16,
            text: 'Most Popular',
            weight: FontWeight.w600,
            size: 18,
            paddingLeft: 20,
          ),
          SizedBox(
            height: 130,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(width: 12),
              itemCount: 3,
              scrollDirection: Axis.horizontal,
              padding: AppSizes.HORIZONTAL,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final List<Map<String, dynamic>> mapTypeList = [
                  {
                    'image': Assets.imagesPed,
                    'color': Color(0xFF515BAA),
                    'specialty': 'Pediatrics',
                  },
                  {
                    'image': Assets.imagesCard,
                    'color': Color(0xFFC61717),
                    'specialty': 'Cardiology',
                  },
                  {
                    'image': Assets.imagesDent,
                    'color': Color(0xFFB2772E),
                    'specialty': 'Dentistry',
                  },
                ];

                return Container(
                  width: 130,
                  margin: EdgeInsets.only(bottom: 10, top: 10),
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
                    spacing: 8,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(mapTypeList[index]['image'], height: 32),
                      MyText(
                        text: mapTypeList[index]['specialty'],
                        size: 14,
                        weight: FontWeight.w600,
                        maxLines: 1,
                        color: mapTypeList[index]['color'],
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
