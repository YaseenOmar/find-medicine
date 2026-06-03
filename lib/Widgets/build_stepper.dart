import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildStepper extends StatelessWidget {
  final int currentStep;
  final List<String> steps;
  final Color activeColor;
  final Color inactiveColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final Function(int) onStepTapped;
  const BuildStepper({
    super.key,
    required this.currentStep,
    required this.steps,
    required this.activeColor,
    required this.inactiveColor,
    required this.activeTextColor,
    required this.inactiveTextColor,
    required this.onStepTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(steps.length, (index) {
        final isLastStep = index == steps.length - 1;
        return Expanded(
          child: Row(
            children: [
              InkWell(
                onTap: () => onStepTapped(index),
                child: _buildStepIndicator(
                  label: steps[index],
                  stepIndex: index + 1,
                  isCompleted: currentStep > index + 1,
                  isActive: currentStep == index + 1,
                ),
              ),
              if (!isLastStep)
                Expanded(
                  child: Divider(
                    color: currentStep > index + 1
                        ? activeColor
                        : inactiveColor,
                    thickness: 1.5,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildStepIndicator({
    required String label,
    required int stepIndex,
    bool isCompleted = false,
    bool isActive = false,
  }) {
    final bool isHighlighted = isCompleted || isActive;

    return Column(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: isHighlighted ? activeColor : inactiveColor,
          child: isCompleted
              ? Icon(Icons.check, color: Colors.white, size: 18.sp)
              : Text(
                  "$stepIndex",
                  style: TextStyle(
                    color: isHighlighted ? activeTextColor : inactiveTextColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        4.height,
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
            color: isHighlighted
                ? activeColor
                : inactiveTextColor.changeOpacity(0.8),
          ),
        ),
      ],
    );
  }
}
