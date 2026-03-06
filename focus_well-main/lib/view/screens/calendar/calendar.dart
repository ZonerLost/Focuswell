import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_fonts.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/screens/calendar/add_calendar.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';

class Calendar extends StatelessWidget {
  const Calendar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: 0,
      child: Scaffold(
        appBar: simpleAppBar(
          title: 'Calendar',
          actions: [
            Center(
              child: GestureDetector(
                onTap: () {
                  Get.to(() => AddCalendar());
                },
                child: Image.asset(Assets.imagesAddRounded, height: 32),
              ),
            ),
            SizedBox(width: 20),
          ],
        ),
        body: Column(
          children: [
            Container(
              margin: AppSizes.DEFAULT,
              height: 48,
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: kGreyColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                labelColor: kPrimaryColor,
                unselectedLabelColor: kQuaternaryColor,
                indicatorColor: kSecondaryColor,
                indicatorWeight: 3,
                labelStyle: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  fontFamily: AppFonts.Outfit,
                  letterSpacing: 0.5,
                ),
                unselectedLabelStyle: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 16,
                  fontFamily: AppFonts.Outfit,

                  letterSpacing: 0.2,
                ),
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: kSecondaryColor,
                ),
                tabs: List.generate(3, (index) {
                  final labels = ['Month', 'Week', 'Day'];
                  return Tab(text: labels[index]);
                }),
              ),
            ),
            Expanded(
              child: TabBarView(
                physics: BouncingScrollPhysics(),
                children: [_TabView(), _TabView(), _TabView()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabView extends StatelessWidget {
  final List<Map<String, dynamic>> goals = [
    {
      'title': 'Project Deadline Review',
      'priorityStatus': PriorityStatus.work,
      'description': '09:00 AM - 10:00 AM\nConference Room 3B',
      'dueDate': 'November 19, 2024',
      'progress': 0.8,
    },
    {
      'title': 'Morning Yoga Session',
      'priorityStatus': PriorityStatus.health,
      'description': '09:00 AM - 10:00 AM\nCommunity Gym',
      'dueDate': 'November 19, 2024',
      'progress': 0.3,
    },
    {
      'title': 'Team Lunch with Marketing',
      'priorityStatus': PriorityStatus.work,
      'description': '12:30 PM - 01:30 PM\nThe Bistro Downtown',
      'dueDate': 'November 19, 2024',
      'progress': 0.5,
    },
    {
      'title': 'Team Lunch with Marketing',
      'priorityStatus': PriorityStatus.social,
      'description': '12:30 PM - 01:30 PM\nThe Bistro Downtown',
      'dueDate': 'November 19, 2024',
      'progress': 0.5,
    },
    {
      'title': 'Family Video Call',
      'priorityStatus': PriorityStatus.health,
      'description': '07:00 PM - 08:00 PM\nHome',
      'dueDate': 'November 19, 2024',
      'progress': 0.2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: AppSizes.DEFAULT,
      physics: BouncingScrollPhysics(),
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFF5FBF4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            spacing: 10,
            children: [
              Image.asset(Assets.imagesSync, height: 20),
              Expanded(
                child: MyText(
                  text: 'Sync successful: All events are up to date.',
                  weight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kGreyColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Image.asset(Assets.imagesAi, height: 20),
                  SizedBox(width: 10),
                  MyText(
                    text: 'AI Powered ',
                    weight: FontWeight.w500,
                    size: 16,
                    color: Color(0xff8C4AE2),
                  ),
                  MyText(
                    text: 'Suggestions',
                    weight: FontWeight.w500,
                    size: 16,
                  ),
                ],
              ),
              MyText(
                paddingTop: 12,
                paddingBottom: 12,
                text:
                    'Discover smart recommendations for free time slots and breaks based on your schedule.',
                color: kQuaternaryColor,
              ),
              MyButton(
                buttonText: '',
                onTap: () {},
                height: 40,
                customChild: Row(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(Assets.imagesShowSuggestion, height: 20),
                    MyText(
                      text: 'Show Suggestion',
                      size: 14,
                      color: kPrimaryColor,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            MyText(
              text: 'Today, November 19',
              weight: FontWeight.w500,
              size: 16,
            ),
            MyText(
              text: 'Add Calendar',
              weight: FontWeight.w500,
              size: 12,
              color: kSecondaryColor,
              decoration: TextDecoration.underline,
            ),
          ],
        ),
        SizedBox(height: 14),
        ListView.builder(
          shrinkWrap: true,
          physics: BouncingScrollPhysics(),
          itemCount: goals.length,
          padding: AppSizes.ZERO,
          itemBuilder: (context, index) {
            return _ProjectCard(
              title: goals[index]['title'],
              description: goals[index]['description'],
              dueDate: goals[index]['dueDate'],
              progress: goals[index]['progress'],
              priorityStatus: goals[index]['priorityStatus'],
            );
          },
        ),
      ],
    );
  }
}

enum PriorityStatus { work, health, social }

class _ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String dueDate;
  final double progress; // 0.0 - 1.0
  final PriorityStatus priorityStatus;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onComplete;

  const _ProjectCard({
    Key? key,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.progress,
    required this.priorityStatus,
    this.onEdit,
    this.onDelete,
    this.onComplete,
  }) : super(key: key);

  Color getPriorityColor() {
    switch (priorityStatus) {
      case PriorityStatus.work:
        return kSecondaryColor;
      case PriorityStatus.health:
        return kGreenColor;
      case PriorityStatus.social:
        return kYellowColor;
    }
  }

  String getPriorityText() {
    switch (priorityStatus) {
      case PriorityStatus.work:
        return 'Work';
      case PriorityStatus.health:
        return 'Health';
      case PriorityStatus.social:
        return 'Social';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        border: Border.all(color: kBorderColor, width: 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 10,
            children: [
              CommonImageView(
                height: 85,
                width: 75,
                url: dummyImg,
                fit: BoxFit.cover,
                radius: 8,
              ),
              Expanded(
                child: Column(
                  spacing: 10,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Expanded(
                          child: MyText(
                            text: title,
                            size: 14,
                            weight: FontWeight.w600,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: getPriorityColor().withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: MyText(
                            text: getPriorityText(),
                            color: getPriorityColor(),
                            size: 12,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: MyText(
                            text: '09:00 AM - 10:00 AM\nConference Room 3B',
                            size: 12,
                            lineHeight: 1.5,
                            color: kQuaternaryColor,
                          ),
                        ),
                        Image.asset(Assets.imagesEdit, height: 16),
                        SizedBox(width: 10),
                        Image.asset(Assets.imagesDelete, height: 17),
                        SizedBox(width: 10),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
