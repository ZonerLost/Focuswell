import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class SuggestionList extends StatelessWidget {
  const SuggestionList({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      {
        'title': 'Block Out Focus Time',
        'time': 'Tomorrow, 9:00 AM - 11:00 AM',
        'description':
            'You have a 2-hour free slot tomorrow morning. Block it out for deep work on your project report.',
        'imagePath': Assets.imagesLowEnergy,
        'buttonText': 'Block Out',
      },
      {
        'title': 'Recommended Meditation',
        'time': '15 minutes',
        'description':
            'Take a 15-minute guided meditation break to recenter yourself. Improves focus and reduces stress.',
        'imagePath': Assets.imagesForHb,
        'buttonText': 'Add to Calender',
      },
      {
        'title': 'Review Project Milestones',
        'time': '45 minutes',
        'description':
            'A 45-minute block is recommended to review upcoming project milestones and ensure timely delivery.',
        'imagePath': Assets.imagesForDiabetic,
        'buttonText': 'Start Now',
      },
      {
        'title': 'Schedule a Coffee Chat',
        'time': 'Today, 2:00 PM - 2:30 PM',
        'description':
            'There’s an open slot this afternoon. Great opportunity to connect with a colleague you’ve been meaning to catch up with.',
        'imagePath': Assets.imagesLowEnergy,
        'buttonText': 'Schedule Now',
      },
    ];
    return Scaffold(
      appBar: simpleAppBar(title: title),
      body: ListView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(),
        itemCount: suggestions.length,
        padding: AppSizes.DEFAULT,
        itemBuilder: (context, index) {
          final suggestion = suggestions[index];
          return _SuggestionCard(
            title: suggestion['title']!,
            time: suggestion['time']!,
            description: suggestion['description']!,
            imagePath: suggestion['imagePath']!,
            onBlockOut: () {},
          );
        },
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  final String title;
  final String time;
  final String description;
  final String imagePath;
  final VoidCallback onBlockOut;
  final VoidCallback? onRemove;

  const _SuggestionCard({
    Key? key,
    required this.title,
    required this.time,
    required this.description,
    required this.imagePath,
    required this.onBlockOut,
    this.onRemove,
  }) : super(key: key);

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Image.asset(imagePath, height: 38),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: MyText(
                            text: title,
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    MyText(
                      paddingTop: 4,
                      text: time,
                      size: 14,
                      color: kQuaternaryColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
          MyText(
            paddingTop: 16,
            text: description,
            size: 14,
            paddingBottom: 12,
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: MyButton(
                  height: 40,
                  textSize: 14,
                  weight: FontWeight.w500,
                  buttonText: 'Block Out',
                  onTap: onBlockOut,
                ),
              ),
              GestureDetector(
                onTap: onRemove,
                child: Image.asset(Assets.imagesRemoveIcon, height: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
