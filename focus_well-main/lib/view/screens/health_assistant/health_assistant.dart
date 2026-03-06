import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/screens/health_assistant/analyze_symptoms.dart';
import 'package:focus_well/view/screens/health_assistant/doctor_detail.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/custom_drop_down_widget.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/instance_manager.dart';

class HealthAssistant extends StatelessWidget {
  const HealthAssistant({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Health Assistant',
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
            padding: EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MyText(
                  text: 'Describe Your Symptoms',
                  weight: FontWeight.w500,
                  size: 16,
                  paddingBottom: 16,
                ),
                CustomDropDown(
                  labelText: 'Select a common symptom:',
                  hintText: 'Choose symptom...',
                  items: [
                    'Choose symptom...',
                    'Headache',
                    'Fever',
                    'Cough',
                    'Fatigue',
                    'Nausea',
                  ],
                  selectedValue: 'Choose symptom...',
                  onChanged: (v) {},
                ),
                MyTextField(
                  labelText: 'Or describe in detail:',
                  hintText:
                      'E.g., \'I have had a persistent cough for 3 days, accompanied by a low-grade fever and body aches.\'',

                  maxLines: 3,
                ),
                MyButton(
                  textSize: 14,
                  weight: FontWeight.w400,
                  buttonText: 'Analyze Symptoms',
                  onTap: () {
                    Get.to(() => AnalyzeSymptoms());
                  },
                  height: 40,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kLightGreenColor,
              boxShadow: [
                BoxShadow(
                  color: kTertiaryColor.withValues(alpha: .16),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MyText(
                  text: 'AI-Powered Suggestions',
                  weight: FontWeight.w500,
                  size: 16,
                  paddingBottom: 16,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      Assets.imagesBulb,
                      height: 20,
                      color: kGreenColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text: 'Self-Care Tips',
                        size: 14,
                        weight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                ...List.generate(5, (index) {
                  final events = [
                    {'title': 'Rest adequately to support recovery.'},
                    {'title': 'Stay hydrated by drinking plenty of fluids.'},
                    {
                      'title':
                          'Consider over-the-counter pain relievers if needed.',
                    },
                    {'title': 'Maintain a balanced diet rich in vitamins.'},
                    {
                      'title':
                          'Avoid strenuous activities that might worsen symptoms.',
                    },
                  ];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Icon(
                            Icons.circle,
                            size: 6,
                            color: kGreenColor,
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: MyText(
                            text: events[index]['title']!,
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      Assets.imagesQuestion,
                      height: 20,
                      color: kGreenColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text: 'Questions for Your Doctor',
                        size: 14,
                        weight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                ...List.generate(5, (index) {
                  final events = [
                    {'title': 'What could be causing these symptoms?'},
                    {
                      'title':
                          'Are there any specific tests I should consider?',
                    },
                    {'title': 'What is the recommended course of treatment?'},
                    {'title': 'How long do you expect these symptoms to last?'},
                    {'title': 'When should I seek emergency care?'},
                  ];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Icon(
                            Icons.circle,
                            size: 6,
                            color: kGreenColor,
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: MyText(
                            text: events[index]['title']!,
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      Assets.imagesBrain,
                      height: 20,
                      color: kGreenColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text: 'Recommended Specialist Types',
                        size: 14,
                        weight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                ...List.generate(5, (index) {
                  final events = [
                    {'title': 'General Practitioner (GP)'},
                    {'title': 'Internal Medicine Physician'},
                    {'title': 'Neurologist (for persistent headaches)'},
                    {'title': 'Pulmonologist (for chronic cough)'},
                    {'title': 'Allergist (if symptoms suggest allergies)'},
                  ];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Icon(
                            Icons.circle,
                            size: 6,
                            color: kGreenColor,
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: MyText(
                            text: events[index]['title']!,
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
          SizedBox(height: 20),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: MyText(
                          text: 'Nearby Doctors',
                          weight: FontWeight.w500,
                          size: 16,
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
                      color: Color(0xffFAFAFB),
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                  child: MyBorderButton(
                    buttonText: 'View All Doctors',
                    onTap: () {},
                    textColor: kSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(16),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      Assets.imagesShield,
                      height: 20,
                      color: kGreenColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: MyText(
                        text: 'Your Privacy Matters',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                MyText(
                  text:
                      'We prioritize your privacy and control over your location data. All health information is securely handled and only used to provide relevant suggestions and connect you with local healthcare providers. You can manage location permissions in your device settings at any time.',
                  size: 13,
                  lineHeight: 1.5,
                  color: kQuaternaryColor,
                ),
              ],
            ),
          ),

          SizedBox(height: 60),
        ],
      ),
    );
  }
}

// file-level mood selector that preserves the original layout but enables selection
class _MoodSelector extends StatefulWidget {
  const _MoodSelector({Key? key}) : super(key: key);

  @override
  State<_MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<_MoodSelector> {
  int _selected = 2; // default neutral

  @override
  Widget build(BuildContext context) {
    final List<String> _items = [
      Assets.imagesAngry,
      Assets.imagesSad,
      Assets.imagesNeutral,
      Assets.imagesHappy,
      Assets.imagesJoyfull,
    ];

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 70,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.imagesMoodBg),
              fit: BoxFit.cover,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ...List.generate(5, (index) {
                return GestureDetector(
                  onTap: () => setState(() => _selected = index),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: index == _selected ? 40 : 26,
                        width: index == _selected ? 40 : 26,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Color(0xffFFD64F),
                            width: index == _selected ? 4 : 0,
                          ),
                        ),
                        child: Center(
                          child: Image.asset(
                            _items[index],
                            height: index == _selected ? 32 : 26,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        if (_selected == 0)
          Positioned(
            left: 28,
            bottom: -10,
            child: Center(child: MyText(text: 'Angry', size: 12)),
          ),
        if (_selected == 1)
          Positioned(
            left: 82,
            bottom: -10,
            child: Center(child: MyText(text: 'Sad', size: 12)),
          ),
        if (_selected == 2)
          Positioned(
            left: 0,
            right: 0,
            bottom: -20,
            child: Center(child: MyText(text: 'Neutral', size: 12)),
          ),
        if (_selected == 3)
          Positioned(
            right: 82,
            bottom: -10,
            child: Center(child: MyText(text: 'Happy', size: 12)),
          ),
        if (_selected == 4)
          Positioned(
            right: 28,
            bottom: -10,
            child: Center(child: MyText(text: 'Excited', size: 12)),
          ),
      ],
    );
  }
}
