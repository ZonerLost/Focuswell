import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class PaymentMethods extends StatelessWidget {
  const PaymentMethods({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> paymentMethods = [
      {
        'icon': Assets.imagesApplePay,
        'title': 'Apple ID',
        'subtitle': 'Balance PKR 26,000',
        'trailing': null,
      },
      {
        'icon': Assets.imagesMaster,
        'title': 'Master Card',
        'subtitle': '*****6544',
        'trailing': null,
      },
      {
        'icon': Assets.imagesVisa,
        'title': 'Visa',
        'subtitle': '****567',
        'trailing': null,
      },
    ];
    return Scaffold(
      appBar: simpleAppBar(title: 'Payment Methods'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          MyText(text: 'Select Any', size: 16, weight: FontWeight.w500),
          SizedBox(height: 10),
          ListView.builder(
            shrinkWrap: true,
            padding: AppSizes.ZERO,
            physics: BouncingScrollPhysics(),
            itemCount: paymentMethods.length,
            itemBuilder: (context, index) {
              final method = paymentMethods[index];
              return Container(
                padding: EdgeInsets.all(12),
                margin: EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: kBorderColor, width: 1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Image.asset(method['icon'], height: 36, width: 36),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            method['title'],
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                            ),
                          ),
                          if (method['subtitle'] != null) ...[
                            SizedBox(height: 6),
                            Text(
                              method['subtitle'],
                              style: TextStyle(
                                color: kQuaternaryColor,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Image.asset(Assets.imagesSync, height: 20),
                  ],
                ),
              );
            },
          ),

          MyText(
            paddingTop: 16,
            text: '+ Add Payment Method',
            size: 14,
            weight: FontWeight.w500,
            color: kSecondaryColor,
          ),
        ],
      ),
    );
  }
}
