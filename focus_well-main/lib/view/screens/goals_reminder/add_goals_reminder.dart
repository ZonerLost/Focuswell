import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class AddGoalsReminder extends StatefulWidget {
  const AddGoalsReminder({super.key});

  @override
  State<AddGoalsReminder> createState() => _AddGoalsReminderState();
}

class _AddGoalsReminderState extends State<AddGoalsReminder> {
  double _progress = 0.4;
  int _selectedPriority = 0; // 0: High, 1: Medium, 2: Low
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  String get _dateText => _selectedDate == null
      ? ''
      : '${_selectedDate!.year}-${_selectedDate!.month.toString().padLeft(2, '0')}-${_selectedDate!.day.toString().padLeft(2, '0')}';
  String get _timeText =>
      _selectedTime == null ? '' : _selectedTime!.format(context);

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final priorityLabels = ['High', 'Medium', 'Low'];
    final priorityColors = [kRedColor, kYellowColor, kGreenColor];
    return Scaffold(
      appBar: simpleAppBar(title: 'Add Goal & Reminder'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          MyTextField(
            labelText: 'Title',
            hintText:
                'Dedicate 30 minutes daily to studying Spanish vocabulary and grammar.......',
            maxLines: 3,
          ),
          GestureDetector(
            onTap: _pickTime,
            child: AbsorbPointer(
              child: MyTextField(
                labelText: 'Time',
                hintText: 'Select Time',
                controller: TextEditingController(text: _timeText),
                prefix: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Image.asset(Assets.imagesTime, height: 20)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: _pickDate,
            child: AbsorbPointer(
              child: MyTextField(
                labelText: 'Date',
                hintText: 'Select Date',
                controller: TextEditingController(text: _dateText),
                prefix: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [Image.asset(Assets.imagesDate, height: 20)],
                ),
              ),
            ),
          ),
          MyText(
            text: 'What % of your project is completed',
            paddingBottom: 12,
            size: 16,
            weight: FontWeight.w500,
          ),
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 4,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 10),
                    overlayShape: RoundSliderOverlayShape(overlayRadius: 20),
                    activeTrackColor: kGreenColor,
                    inactiveTrackColor: kGreyColor3.withValues(alpha: .3),
                    thumbColor: kPrimaryColor,
                    overlayColor: kPrimaryColor.withValues(alpha: .2),
                    trackShape: CustomTrackShape(),
                  ),
                  child: Slider(
                    value: _progress,
                    min: 0.0,
                    max: 1.0,
                    divisions: 100,
                    label: '${(_progress * 100).round()}%',
                    onChanged: (value) {
                      setState(() {
                        _progress = value;
                      });
                    },
                    activeColor: kGreenColor,
                  ),
                ),
              ),
              MyText(
                paddingLeft: 16,
                text: '${(_progress * 100).round()}%',
                size: 16,
                weight: FontWeight.w500,
              ),
            ],
          ),
          MyText(
            paddingTop: 16,
            text: 'Select priority',
            paddingBottom: 12,
            size: 16,
            weight: FontWeight.w500,
          ),
          Row(
            spacing: 8,
            children: List.generate(3, (index) {
              return Expanded(
                child: MyBorderButton(
                  height: 35,
                  radius: 8,
                  textSize: 14,
                  weight: FontWeight.w400,
                  textColor: _selectedPriority == index
                      ? kPrimaryColor
                      : priorityColors[index],
                  bgColor: _selectedPriority == index
                      ? priorityColors[index]
                      : priorityColors[index].withValues(alpha: .1),
                  borderColor: priorityColors[index],
                  buttonText: priorityLabels[index],
                  onTap: () {
                    setState(() {
                      _selectedPriority = index;
                    });
                  },
                ),
              );
            }),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: AppSizes.DEFAULT,
        child: MyButton(
          buttonText: 'Save',
          onTap: () {
            // You can use _progress and _selectedPriority here
          },
        ),
      ),
    );
  }
}

class CustomTrackShape extends RoundedRectSliderTrackShape {
  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight!) / 2;
    final trackWidth = parentBox.size.width;
    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
