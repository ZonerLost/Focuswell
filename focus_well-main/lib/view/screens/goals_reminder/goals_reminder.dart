import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/screens/goals_reminder/add_goals_reminder.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class GoalsReminder extends StatelessWidget {
  const GoalsReminder({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> goals = [
      {
        'title': 'Learn a New Language',
        'priorityStatus': PriorityStatus.high,
        'description':
            'Dedicate 30 minutes daily to studying Spanish vocabulary and grammar.',
        'dueDate': 'December 31, 2024',
        'progress': 0.65,
      },
      {
        'title': 'Complete Book Manuscript',
        'priorityStatus': PriorityStatus.high,
        'description':
            'Finish writing the first draft of the sci-fi novel by end of Q3.',
        'dueDate': 'September 30, 2024',
        'progress': 0.40,
      },
      {
        'title': 'Run a Marathon',
        'priorityStatus': PriorityStatus.medium,
        'description':
            'Follow a 16-week training plan to complete the city marathon.',
        'dueDate': 'November 15, 2024',
        'progress': 0.25,
      },
    ];
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Goals & Reminder',
        actions: [
          Center(
            child: GestureDetector(
              onTap: () {
                Get.to(() => AddGoalsReminder());
              },
              child: Image.asset(Assets.imagesAddRounded, height: 32),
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
          MyTextField(
            hintText: 'Search...',
            prefix: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(Assets.imagesSearch, height: 20)],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: BouncingScrollPhysics(),
            itemCount: goals.length,
            padding: AppSizes.ZERO,
            itemBuilder: (context, index) {
              return _GoalReminderCard(
                title: goals[index]['title'],
                description: goals[index]['description'],
                dueDate: goals[index]['dueDate'],
                progress: goals[index]['progress'],
                priorityStatus: goals[index]['priorityStatus'],
              );
            },
          ),
        ],
      ),
    );
  }
}

enum PriorityStatus { high, medium, low }

class _GoalReminderCard extends StatelessWidget {
  final String title;
  final String description;
  final String dueDate;
  final double progress; // 0.0 - 1.0
  final PriorityStatus priorityStatus;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final VoidCallback? onComplete;

  const _GoalReminderCard({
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
      case PriorityStatus.high:
        return kRedColor;
      case PriorityStatus.medium:
        return kYellowColor;
      case PriorityStatus.low:
        return kGreenColor;
    }
  }

  String getPriorityText() {
    switch (priorityStatus) {
      case PriorityStatus.high:
        return 'High';
      case PriorityStatus.medium:
        return 'Medium';
      case PriorityStatus.low:
        return 'Low';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        border: Border.all(color: kBorderColor, width: 1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: MyText(text: title, size: 16, weight: FontWeight.w600),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: getPriorityColor(),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: MyText(
                  text: getPriorityText(),
                  color: kPrimaryColor,
                  size: 12,
                ),
              ),
            ],
          ),
          MyText(
            paddingTop: 4,
            text: description,
            size: 14,
            color: kQuaternaryColor,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Image.asset(
                Assets.imagesCalendar,
                height: 16,
                color: kQuaternaryColor,
              ),
              SizedBox(width: 6),
              Expanded(
                child: MyText(
                  text: 'Due: $dueDate',
                  size: 14,
                  color: kQuaternaryColor,
                ),
              ),
            ],
          ),
          Container(
            height: 1,
            color: kBorderColor,
            margin: EdgeInsets.symmetric(vertical: 16),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 64,
                    height: 64,
                    child: CircularProgressIndicator(
                      value: progress,
                      strokeWidth: 6,
                      backgroundColor: kBorderColor,
                      color: kSecondaryColor,
                    ),
                  ),
                  MyText(
                    text: '${(progress * 100).toInt()}%',
                    size: 14,
                    color: kSecondaryColor,
                    weight: FontWeight.bold,
                  ),
                ],
              ),
              MyText(
                text: 'Progress: ${(progress * 100).toInt()}%',
                size: 14,
                color: kYellowColor,
              ),
            ],
          ),
          SizedBox(height: 6),
          Container(
            height: 1,
            color: kBorderColor,
            margin: EdgeInsets.symmetric(vertical: 10),
          ),
          Row(
            spacing: 6,
            children: [
              Expanded(
                child: MyBorderButton(
                  height: 30,
                  radius: 6,
                  borderColor: kBorderColor,
                  buttonText: '',
                  onTap: onEdit ?? () {},
                  customChild: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(Assets.imagesEdit, height: 14),
                      MyText(
                        text: 'Edit',
                        paddingRight: 4,
                        paddingLeft: 4,
                        size: 12,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: MyBorderButton(
                  height: 30,
                  radius: 6,
                  borderColor: kRedColor,
                  buttonText: '',
                  onTap: onDelete ?? () {},
                  customChild: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        Assets.imagesDelete,
                        height: 14,
                        color: kRedColor,
                      ),
                      MyText(
                        text: 'Delete',
                        paddingRight: 4,
                        paddingLeft: 4,
                        size: 12,
                        color: kRedColor,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: MyBorderButton(
                  height: 30,
                  radius: 6,
                  buttonText: '',
                  onTap: onComplete ?? () {},
                  borderColor: kGreenColor,
                  customChild: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        Assets.imagesComplete,
                        height: 14,
                        color: kGreenColor,
                      ),
                      MyText(
                        text: 'Complete',
                        paddingRight: 4,
                        paddingLeft: 4,
                        size: 12,
                        color: kGreenColor,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
