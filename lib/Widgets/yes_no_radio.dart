import 'package:find_medicine/Consts/app_color.dart';
import 'package:flutter/material.dart';

class YesNoRadio extends StatelessWidget {
  final String label;
  final bool value;
  final bool groupValue;
  final ValueChanged<bool> onChanged;
  const YesNoRadio({
    super.key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: RadioListTile<bool>.adaptive(
        title: Text(label),
        value: value,
        activeColor: AppColor.secondaryColor,
        groupValue: groupValue,
        onChanged: (val) => onChanged(val!),
      ),
    );
  }
}
