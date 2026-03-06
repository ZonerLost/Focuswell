import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Home',
        leadingWidth: 70,
        leadingWidget: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyText(
              paddingRight: 5,
              text: 'LOGO',
              size: 16,
              weight: FontWeight.w700,
              color: kPrimaryColor,
            ),
          ],
        ),
        actions: [
          Center(child: Image.asset(Assets.imagesNotification, height: 24)),
          SizedBox(width: 12),
          Center(
            child: CommonImageView(
              height: 40,
              width: 40,
              radius: 100,
              url: dummyImg,
            ),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          Container(
            height: 48,
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              boxShadow: [
                BoxShadow(
                  color: kTertiaryColor.withValues(alpha: .16),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
              border: Border.all(width: 1.0, color: kBorderColor),
            ),
            child: Row(
              children: [
                MyText(text: 'John Doe', size: 18, weight: FontWeight.w600),
                SizedBox(width: 8),
                MyText(
                  text: 'Good Morning, 👋',
                  size: 14,
                  weight: FontWeight.w400,
                  color: kQuaternaryColor,
                ),
              ],
            ),
          ),
          Image.asset(Assets.imagesBanner),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kGreyColor4,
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
                  text: 'Today\'s Focus',
                  weight: FontWeight.w500,
                  size: 16,
                  paddingBottom: 16,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Image.asset(Assets.imagesStar, height: 16),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MyText(
                            text:
                                'Your focus today should be on completing outstanding tasks and reviewing your calendar for upcoming deadlines. Prioritize deep work sessions in the morning.',
                            color: kTertiaryColor.withValues(alpha: 0.8),
                            lineHeight: 1.5,
                            paddingBottom: 10,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: MyBorderButton(
                                  buttonText: '',
                                  onTap: () {},
                                  height: 40,
                                  radius: 6,
                                  bgColor: kPrimaryColor,
                                  borderColor: kBorderColor,
                                  customChild: Row(
                                    spacing: 10,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        Assets.imagesRefresh,
                                        height: 16,
                                      ),
                                      MyText(
                                        text: 'Refresh',
                                        size: 14,
                                        color: kTertiaryColor,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: MyBorderButton(
                                  buttonText: '',
                                  onTap: () {},
                                  height: 40,
                                  radius: 6,
                                  bgColor: kPrimaryColor,
                                  borderColor: kBorderColor,
                                  customChild: Row(
                                    spacing: 10,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        Assets.imagesRegenerate,
                                        height: 16,
                                      ),
                                      MyText(
                                        text: 'Regenerate',
                                        size: 14,
                                        color: kTertiaryColor,
                                      ),
                                    ],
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
                MyText(
                  text: 'Upcoming Events',
                  weight: FontWeight.w500,
                  size: 16,
                  paddingBottom: 16,
                ),
                ...List.generate(3, (index) {
                  final events = [
                    {'title': 'Team Sync Meeting', 'time': '10:00 AM'},
                    {'title': 'Project Deadline Review', 'time': '02:00 PM'},
                    {'title': 'Client Call - Q3 Strategy', 'time': '04:30 PM'},
                  ];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(Assets.imagesCalendar, height: 18),
                        SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              MyText(
                                size: 14,
                                text: events[index]['time']!,
                                color: kQuaternaryColor,
                                paddingBottom: 4,
                              ),
                              MyText(
                                text: events[index]['title']!,
                                size: 15,
                                weight: FontWeight.w500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 8),
                MyBorderButton(
                  textSize: 14,
                  radius: 16,
                  weight: FontWeight.w400,
                  textColor: kSecondaryColor,
                  buttonText: 'Open Full Calendar',
                  onTap: () {},
                  height: 40,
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
                MyText(
                  text: 'How are you feeling today?',
                  weight: FontWeight.w500,
                  size: 16,
                  paddingBottom: 16,
                ),
                _MoodSelector(),
                SizedBox(height: 30),
                MyTextField(
                  fillColor: Color(0xffF3F4F6),
                  hintText: 'Add a quick note about your mood...',
                  maxLines: 3,
                ),
                MyButton(
                  textSize: 14,
                  weight: FontWeight.w400,
                  buttonText: 'Save Mood',
                  onTap: () {},
                  height: 40,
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
                MyText(
                  text: 'Daily Health Tip',
                  weight: FontWeight.w500,
                  size: 16,
                  paddingBottom: 16,
                ),
                ...List.generate(1, (index) {
                  final events = [
                    {
                      'title':
                          'Stay hydrated by drinking at least 8 glasses of water daily.',
                    },
                  ];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(Assets.imagesBulb, height: 20),
                        SizedBox(width: 8),
                        Expanded(child: MyText(text: events[index]['title']!)),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 8),
                MyBorderButton(
                  textSize: 14,
                  radius: 6,
                  borderColor: kBorderColor,
                  weight: FontWeight.w400,
                  textColor: kQuaternaryColor,
                  buttonText: 'Next Tip',
                  onTap: () {},
                  height: 40,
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
