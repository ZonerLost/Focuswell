import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class AddCalendar extends StatefulWidget {
  const AddCalendar({super.key});

  @override
  State<AddCalendar> createState() => _AddCalendarState();
}

class _AddCalendarState extends State<AddCalendar> {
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
    final priorityLabels = ['Health', 'Work', 'Social', 'Add more'];
    final priorityColors = [
      Color(0xFF53A540), // Health
      Color(0xFF467ED8), // Work
      Color(0xFFF4A462), // Social
      Color(0xFFA1A1A1), // Add more
    ];
    return Scaffold(
      appBar: simpleAppBar(title: 'Add Calendar'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          Image.asset(Assets.imagesAddCalendar),
          SizedBox(height: 16),
          MyTextField(
            labelText: 'Project name',
            hintText: 'example@gmail.com',
            prefix: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(Assets.imagesProjectName, height: 20)],
            ),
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
          MyTextField(
            labelText: 'Location',
            hintText: '123 Main St, Springfield',
            prefix: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset(Assets.imagesLocation, height: 20)],
            ),
          ),
          MyText(
            text: 'Category',
            paddingBottom: 4,
            size: 12,
            weight: FontWeight.w500,
          ),
          Row(
            spacing: 6,
            children: List.generate(priorityLabels.length, (index) {
              return Expanded(
                child: MyButton(
                  height: 35,
                  radius: 50,
                  textSize: 12,
                  weight: FontWeight.w500,
                  textColor: priorityColors[index],
                  bgColor: priorityColors[index].withValues(alpha: .1),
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
        child: MyButton(buttonText: 'Add', onTap: () {}),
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
