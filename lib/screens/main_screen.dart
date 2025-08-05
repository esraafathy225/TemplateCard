import 'package:flutter/material.dart';

import '../components/template_card.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TemplateCard(
              imagePath: 'assets/images/image_1.png',
              title: 'Customize this email template!',
              isVisible: false,
              description:
                  'Boost your emails with Blush! Create dope emails easy and fast! Install the Blush plugin to customize all the illustrations!'),
          Row(
            children: [
              Expanded(
                  child: TemplateCard(
                      imagePath: 'assets/images/image_2.png',
                      title: 'Customize this email template!',
                      description:
                          'Boost your emails with Blush! Create dope emails easy and fast! Install the Blush plugin to customize all the illustrations!')),
              SizedBox(width: 16,),
              Expanded(
                  child: TemplateCard(
                      imagePath: 'assets/images/image_3.png',
                      title: 'Customize this email template!',
                      description:
                          'Boost your emails with Blush! Create dope emails easy and fast! Install the Blush plugin to customize all the illustrations!'))
            ],
          )
        ],
      ),
    ));
  }
}
