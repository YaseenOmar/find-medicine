import 'package:find_medicine/Helpers/styles_helper.dart' show ColorSchemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDivider extends StatelessWidget {
  final double height;
  const CustomDivider({super.key, this.height =1});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height,
      thickness: 1,
      color:  Get.theme.colorScheme.disabled,
      indent: 1,
    );
  }
}
