import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/screens/smart_suggestion/suggestion_list.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class SmartSuggestion extends StatelessWidget {
  const SmartSuggestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Smart Suggestions'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          Row(
            children: [
              Expanded(
                child: _SuggestionCard(
                  onTap: () {
                    Get.to(() => SuggestionList(title: 'Dietary Suggestions'));
                  },
                  image: Assets.imagesDietary,
                  label: 'Dietary Suggestions',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _SuggestionCard(
                  onTap: () {
                    Get.to(
                      () => SuggestionList(
                        title: 'Herbal / Homeopathic Remedies',
                      ),
                    );
                  },
                  image: Assets.imagesHerbal,
                  label: 'Herbal / Homeopathic Remedies',
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          _SuggestionCard(
            onTap: () {
              Get.to(() => SuggestionList(title: 'Lifestyle Adjustments'));
            },
            image: Assets.imagesLifeStyle,
            label: 'Lifestyle Adjustments',
          ),
        ],
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  final String image;
  final String label;
  final VoidCallback? onTap;

  const _SuggestionCard({required this.image, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 160,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(image)),
          color: kPrimaryColor,
          border: Border.all(color: kBorderColor, width: 1.0),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: kSecondaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
              ),
              child: Center(
                child: MyText(
                  text: label,
                  weight: FontWeight.w600,
                  size: 12,
                  color: kPrimaryColor,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
