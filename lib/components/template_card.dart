import 'package:flutter/material.dart';

class TemplateCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final bool isVisible;

  TemplateCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    this.isVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(imagePath),
        SizedBox(
          height: 8,
        ),
        Text(
          title,
          style: TextStyle(
              color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(description, style: TextStyle(color: Colors.black, fontSize: 14)),
        SizedBox(
          height: 8,
        ),
        Center(
          child: Visibility(
            visible: isVisible,
            child: ElevatedButton(
                onPressed: null,
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.white,// Background color
                  side: BorderSide(color: Colors.black, width: 2),
                  // Border (stroke)
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8), // Border radius
                  ),
                ),
                child: Text(
                  'Try it now',
                  style: TextStyle(color: Colors.black),
                )),
          ),
        ),
      ],
    );
  }
}
