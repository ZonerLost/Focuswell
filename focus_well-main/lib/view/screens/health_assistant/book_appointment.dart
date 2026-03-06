import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/widget/common_image_view_widget.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';

class BookAppointment extends StatefulWidget {
  const BookAppointment({super.key});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Book Appointment'),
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
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(Assets.imagesDocBg),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CommonImageView(
                        width: 85,
                        height: 110,
                        radius: 8,
                        url: dummyImg,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: kPrimaryColor.withValues(alpha: 0.3),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  child: MyText(
                                    text: 'Specialistic on Allergists',
                                    size: 10,
                                    color: kPrimaryColor,
                                    paddingLeft: 10,
                                    paddingRight: 10,
                                    paddingTop: 4,
                                    paddingBottom: 4,
                                  ),
                                ),
                              ],
                            ),
                            MyText(
                              paddingTop: 6,
                              text: 'Dr. Sarah Chen',
                              size: 14,
                              color: kPrimaryColor,
                              weight: FontWeight.w500,
                              paddingBottom: 4,
                            ),
                            MyText(
                              text: 'Eric.san@gnail.coms',
                              size: 12,
                              color: kPrimaryColor.withValues(alpha: .7),
                              paddingBottom: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(4, (index) {
                                final ratingItems = [
                                  {'image': Assets.imagesRate, 'title': '4.9'},
                                  {
                                    'image': Assets.imagesExp,
                                    'title': '12 years',
                                  },
                                  {
                                    'image': Assets.imagesSeats,
                                    'title': '2 left',
                                  },
                                  {
                                    'image': Assets.imagesMessage,
                                    'title': '230',
                                  },
                                ];

                                final item = ratingItems[index];
                                return Row(
                                  children: [
                                    Column(
                                      spacing: 4,
                                      children: [
                                        Image.asset(item['image']!, height: 10),
                                        MyText(
                                          text: item['title']!,
                                          size: 12,
                                          color: kPrimaryColor,
                                        ),
                                      ],
                                    ),
                                    if (index < ratingItems.length - 1)
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        height: 24,
                                        width: 1,
                                        color: kPrimaryColor.withValues(
                                          alpha: .2,
                                        ),
                                      ),
                                  ],
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                MyTextField(
                  fillColor: kFillColor2,
                  labelText: 'Patient Name',
                  hintText: 'Arif Hassan Patel',
                ),
                Row(
                  children: [
                    Expanded(
                      child: MyText(
                        text: 'Select Date',
                        size: 12,
                        weight: FontWeight.w500,
                      ),
                    ),
                    Image.asset(Assets.imagesNext, height: 20),
                  ],
                ),
                SizedBox(height: 8),
                EasyDateTimeLinePicker.itemBuilder(
                  firstDate: DateTime(2025, 1, 1),
                  lastDate: DateTime(2030, 3, 18),
                  focusedDate: _selectedDate,
                  itemExtent: 63.0,
                  timelineOptions: TimelineOptions(height: 63),
                  physics: BouncingScrollPhysics(),
                  headerOptions: HeaderOptions(
                    headerBuilder: (context, date, onTap) {
                      return SizedBox();
                    },
                  ),
                  itemBuilder:
                      (context, date, isSelected, isDisabled, isToday, onTap) {
                        return GestureDetector(
                          onTap: onTap,
                          child: Container(
                            width: 48,
                            padding: EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: isSelected ? kSecondaryColor : kFillColor2,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                MyText(
                                  text: [
                                    'Mon',
                                    'Tue',
                                    'Wed',
                                    'Thu',
                                    'Fri',
                                    'Sat',
                                    'Sun',
                                  ][date.weekday - 1].toUpperCase(),
                                  size: 14,
                                  textAlign: TextAlign.center,
                                  weight: FontWeight.w500,
                                  color: isSelected
                                      ? kPrimaryColor
                                      : kGreyColor6,
                                ),
                                MyText(
                                  text: date.day.toString(),
                                  size: 14,
                                  textAlign: TextAlign.center,
                                  weight: FontWeight.w500,
                                  color: isSelected
                                      ? kPrimaryColor
                                      : kGreyColor6,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                  onDateChange: (date) {
                    setState(() {
                      _selectedDate = date;
                    });
                  },
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: MyTextField(
                        isReadOnly: true,
                        fillColor: kFillColor2,
                        labelText: 'Start Time',
                        hintText: '12:15 PM',
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: MyTextField(
                        isReadOnly: true,
                        fillColor: kFillColor2,
                        labelText: 'End Time',
                        hintText: '2:15 PM',
                      ),
                    ),
                  ],
                ),
                MyTextField(
                  fillColor: kFillColor2,
                  labelText: 'Complaint',
                  hintText:
                      'Lately, I\'ve been feeling constantly fatigued and lacking energy.',
                  maxLines: 5,
                  marginBottom: 0,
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
            Get.dialog(_AppointmentBooked());
          },
        ),
      ),
    );
  }
}

class _AppointmentBooked extends StatelessWidget {
  const _AppointmentBooked({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Material(
          color: Colors.transparent,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: kPrimaryColor,
              border: Border.all(width: 1.0, color: kInputBorderColor),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(Assets.imagesBooked, height: 110),
                MyText(
                  text: 'Appointment Booked Successfully!',
                  size: 24,
                  weight: FontWeight.w500,
                  textAlign: TextAlign.center,
                  paddingTop: 6,
                ),
                MyText(
                  paddingTop: 8,
                  text:
                      'Your appointment has been confirmed. We’ll send you a reminder before it starts.',
                  color: kQuaternaryColor,
                  textAlign: TextAlign.center,
                  lineHeight: 1.5,
                  size: 14,
                  paddingBottom: 8,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
