import 'package:demo_project/components/common_image_view.dart';
import 'package:demo_project/core/responsive_sizes.dart';
import 'package:flutter/material.dart';

class MiniIcon extends StatelessWidget {
  final String iconName;
  final String? text;
  final VoidCallback? onTap;
  const MiniIcon({super.key, required this.iconName, this.onTap, this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CommonImageView(
          svgPath: iconName,
          height: 24.kh,
          width: 24.kw,
          fit: BoxFit.contain,
        ),
        if (text != null) ...[
          4.kheightBox,
          Text(
            text!,
            style: TextStyle(
              color: Color(0xFF536471),
              fontSize: 11.kh,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}
