import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/main.dart';
import 'package:focus_well/view/screens/calendar/add_calendar.dart';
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
import 'package:syncfusion_flutter_charts/charts.dart';

class StatsHistory extends StatelessWidget {
  const StatsHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(
        title: 'Stats & history',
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
                Row(
                  children: [
                    Expanded(
                      child: MyText(
                        text: 'TODAY’S MOOD',
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                    ),
                    Image.asset(
                      Assets.imagesCalendar,
                      height: 16,
                      color: kQuaternaryColor,
                    ),
                    MyText(
                      paddingLeft: 4,
                      text: 'Today, Oct 26',
                      color: kQuaternaryColor,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Image.asset(Assets.imagesEmoji, height: 18),
                    Expanded(
                      child: MyText(
                        paddingLeft: 8,
                        text: 'How are you feeling?',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  spacing: 12,
                  children: [
                    Image.asset(Assets.imagesEm, height: 32),
                    Expanded(
                      child: SliderTheme(
                        data: SliderThemeData(
                          trackHeight: 4,
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 10,
                          ),
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: 20,
                          ),
                          activeTrackColor: kGreenColor,
                          inactiveTrackColor: kGreyColor3.withValues(alpha: .3),
                          thumbColor: kPrimaryColor,
                          overlayColor: kPrimaryColor.withValues(alpha: .2),
                          trackShape: CustomTrackShape(),
                        ),
                        child: Slider(
                          value: 0.5,
                          min: 0.0,
                          max: 1.0,
                          onChanged: (value) {},
                          activeColor: kGreenColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Row(
                  children: [
                    Image.asset(Assets.imagesEnergy, height: 18),
                    Expanded(
                      child: MyText(
                        paddingLeft: 8,
                        text: 'Energy Level',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SliderTheme(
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
                    value: 0.5,
                    min: 0.0,
                    max: 1.0,
                    onChanged: (value) {},
                    activeColor: kGreenColor,
                  ),
                ),

                Row(
                  children: [
                    Image.asset(Assets.imagesTags, height: 18),
                    Expanded(
                      child: MyText(
                        paddingLeft: 8,
                        text: 'Tags',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      [
                        'Anxious',
                        'Calm',
                        'Energetic',
                        'Relaxed',
                        'Stressed',
                        'Focused',
                        'Joyful',
                      ].map((tag) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: kFillColor2,
                            border: Border.all(color: kBorderColor, width: 1.0),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: MyText(
                            text: tag,
                            size: 13,
                            color: kQuaternaryColor,
                          ),
                        );
                      }).toList(),
                ),
                SizedBox(height: 14),
                Row(
                  children: [
                    Image.asset(Assets.imagesNotes, height: 18),
                    Expanded(
                      child: MyText(
                        paddingLeft: 8,
                        text: 'Notes',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                MyTextField(
                  hintText: 'Add any thoughts or details about your day...',
                  maxLines: 3,
                ),
                MyButton(
                  textSize: 14,
                  weight: FontWeight.w400,
                  buttonText: 'Check in Now',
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
                Row(
                  children: [
                    Expanded(
                      child: MyText(
                        text: 'Mood\nHistory',
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                    ),
                    Container(
                      width: 180,
                      padding: EdgeInsets.all(4),
                      height: 40,
                      decoration: BoxDecoration(
                        color: kGreyColor5,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        children: List.generate(3, (index) {
                          final labels = ['Daily', 'Weekly', 'Monthly'];
                          final isSelected = index == 0;
                          return Expanded(
                            child: Container(
                              height: Get.height,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? kSecondaryColor
                                    : kFillColor2,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Center(
                                child: MyText(
                                  text: labels[index],
                                  size: 12,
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
                SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: Builder(
                    builder: (context) {
                      // sample data for the stacked spline chart
                      final List<_ChartData> dataA = [
                        _ChartData('Mon', 30),
                        _ChartData('Tue', 40),
                        _ChartData('Wed', 20),
                        _ChartData('Thu', 50),
                        _ChartData('Fri', 40),
                        _ChartData('Sat', 30),
                        _ChartData('Sun', 40),
                      ];
                      final List<_ChartData> dataB = [
                        _ChartData('Mon', 20),
                        _ChartData('Tue', 10),
                        _ChartData('Wed', 30),
                        _ChartData('Thu', 20),
                        _ChartData('Fri', 10),
                        _ChartData('Sat', 20),
                        _ChartData('Sun', 10),
                      ];

                      return SfCartesianChart(
                        plotAreaBorderWidth: 0,
                        primaryXAxis: CategoryAxis(
                          majorGridLines: MajorGridLines(width: 0),
                          axisLine: AxisLine(width: 0),
                        ),
                        primaryYAxis: NumericAxis(
                          minimum: 0,
                          edgeLabelPlacement: EdgeLabelPlacement.shift,
                          placeLabelsNearAxisLine: false,
                          maximum: 100,
                          interval: 25,
                          majorGridLines: MajorGridLines(
                            width: 0.5,
                            color: kBorderColor,
                          ),
                          axisLine: AxisLine(width: 0),
                          labelStyle: TextStyle(color: kQuaternaryColor),
                        ),
                        tooltipBehavior: TooltipBehavior(enable: true),
                        legend: Legend(
                          position: LegendPosition.bottom,
                          isVisible: true,
                          legendItemBuilder:
                              (legendText, series, point, seriesIndex) {
                                return Row(
                                  spacing: 6,
                                  children: [
                                    Container(
                                      height: 8,
                                      width: 8,
                                      color: legendText == 'Mood Score'
                                          ? kGreenColor
                                          : Color(0xffB1844E),
                                    ),
                                    MyText(text: legendText),
                                  ],
                                );
                              },
                        ),
                        series: <CartesianSeries>[
                          SplineSeries<_ChartData, String>(
                            dataSource: dataA,
                            xValueMapper: (d, i) => d.x,
                            yValueMapper: (d, i) => d.y,
                            color: kGreenColor,
                            splineType: SplineType.natural,
                            width: 2,
                            name: 'Mood Score',
                            markerSettings: MarkerSettings(
                              isVisible: true,
                              color: kGreenColor,
                            ),
                          ),
                          SplineSeries<_ChartData, String>(
                            dataSource: dataB,
                            xValueMapper: (d, i) => d.x,
                            yValueMapper: (d, i) => d.y,
                            color: Color(0xffB1844E),
                            splineType: SplineType.natural,
                            width: 2,
                            name: 'Energy Level',
                            markerSettings: MarkerSettings(
                              isVisible: true,
                              color: Color(0xffB1844E),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Row(
                  children: [
                    Image.asset(Assets.imagesRecent, height: 18),
                    Expanded(
                      child: MyText(
                        paddingLeft: 8,
                        text: 'Recent Entries',
                        weight: FontWeight.w500,
                        size: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: kBorderColor, width: 1.0),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: AppSizes.ZERO,
                    physics: BouncingScrollPhysics(),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(text: '😁', size: 18),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    MyText(
                                      text: 'Oct 20',
                                      color: kQuaternaryColor,
                                    ),
                                    MyText(
                                      text: '8:00 AM',
                                      color: kQuaternaryColor,
                                    ),
                                  ],
                                ),
                                MyText(
                                  paddingTop: 4,
                                  paddingBottom: 4,
                                  text:
                                      'Great morning after a good night\'s sleep.',
                                ),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: ['Anxious', 'Calm'].map((tag) {
                                    return Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: kFillColor2,
                                        border: Border.all(
                                          color: kBorderColor,
                                          width: 1.0,
                                        ),
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: MyText(
                                        text: tag,
                                        size: 12,
                                        color: kTertiaryColor,
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return Container(
                        height: 1,
                        color: kBorderColor,
                        margin: EdgeInsets.symmetric(vertical: 12),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xffF5FAF5),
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
                  children: [
                    Expanded(
                      child: MyText(
                        text: 'Weekly Wellness Report',
                        weight: FontWeight.w600,
                        size: 16,
                      ),
                    ),
                    Image.asset(Assets.imagesShare, height: 16),
                  ],
                ),
                SizedBox(height: 16),
                MyText(
                  text:
                      'This week, your mood trended generally positive, with a notable dip mid-week. Focus on stress-reduction techniques during peak periods.',
                  size: 14,
                  lineHeight: 1.5,
                  paddingBottom: 12,
                ),
                MyText(
                  text: 'Key Insights:',
                  size: 14,
                  weight: FontWeight.w500,
                ),
                SizedBox(height: 12),
                ...List.generate(3, (index) {
                  final events = [
                    {
                      'title':
                          'Your energy levels are highest in the mornings.',
                    },
                    {
                      'title':
                          'Stress spikes are often linked to work deadlines.',
                    },
                    {
                      'title':
                          'Mindfulness practices (like meditation) significantly improve your mood.',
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
                MyText(text: 'Suggestions:', size: 14, weight: FontWeight.w500),
                SizedBox(height: 12),
                ...List.generate(3, (index) {
                  final events = [
                    {
                      'title':
                          'Schedule short breaks for mindfulness during busy workdays.',
                    },
                    {
                      'title':
                          'Incorporate light exercise in the evening to wind down.',
                    },
                    {
                      'title':
                          'Connect with friends or family for social support.',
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
                MyText(text: 'Mood Trend:', size: 14, weight: FontWeight.w500),
                SizedBox(
                  height: 200,
                  child: Builder(
                    builder: (context) {
                      // sample data for the stacked spline chart
                      final List<_ChartData> dataA = [
                        _ChartData('Mon', 30),
                        _ChartData('Tue', 40),
                        _ChartData('Wed', 20),
                        _ChartData('Thu', 50),
                        _ChartData('Fri', 40),
                        _ChartData('Sat', 30),
                        _ChartData('Sun', 40),
                      ];

                      return SfCartesianChart(
                        plotAreaBorderWidth: 0,
                        primaryXAxis: CategoryAxis(
                          majorGridLines: MajorGridLines(width: 0),
                          axisLine: AxisLine(width: 0),
                        ),
                        primaryYAxis: NumericAxis(
                          minimum: 0,
                          edgeLabelPlacement: EdgeLabelPlacement.shift,
                          placeLabelsNearAxisLine: false,
                          maximum: 100,
                          interval: 25,
                          majorGridLines: MajorGridLines(
                            width: 0.5,
                            color: kBorderColor,
                          ),
                          axisLine: AxisLine(width: 0),
                          labelStyle: TextStyle(color: kQuaternaryColor),
                        ),
                        tooltipBehavior: TooltipBehavior(enable: true),

                        series: <CartesianSeries>[
                          SplineSeries<_ChartData, String>(
                            dataSource: dataA,
                            xValueMapper: (d, i) => d.x,
                            yValueMapper: (d, i) => d.y,
                            color: kGreenColor,
                            splineType: SplineType.natural,
                            width: 2,
                            name: 'Mood Score',
                            markerSettings: MarkerSettings(
                              isVisible: true,
                              color: kGreenColor,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                SizedBox(height: 12),
                MyText(text: 'Key Entries:', size: 14, weight: FontWeight.w500),
                SizedBox(height: 12),
                ListView.builder(
                  shrinkWrap: true,
                  padding: AppSizes.ZERO,
                  physics: BouncingScrollPhysics(),
                  itemCount: 2,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MyText(text: '😁', size: 18),
                          SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                MyText(
                                  paddingBottom: 4,
                                  text:
                                      'Great morning after a good night\'s sleep.',
                                ),
                                MyText(text: 'Oct 20', color: kQuaternaryColor),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                SizedBox(height: 12),
                MyBorderButton(
                  buttonText: 'View Full Report',
                  onTap: () {},
                  bgColor: kPrimaryColor,
                  textColor: kTertiaryColor,
                  borderColor: kTertiaryColor,
                  radius: 8,
                  height: 40,
                  textSize: 14,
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

// Simple chart data model
class _ChartData {
  final String x;
  final double y;

  _ChartData(this.x, this.y);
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
