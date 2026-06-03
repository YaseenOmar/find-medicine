import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:find_medicine/Consts/app_color.dart';
class PinCodeField extends StatefulWidget {
  final TextEditingController controller;
  final int length;
  final Function(String) onCompleted;
  final Function(String)? onChanged;

  const PinCodeField({
    super.key,
    required this.controller,
    this.length = 4,
    required this.onCompleted,
    this.onChanged,
  });

  @override
  State<PinCodeField> createState() => _PinCodeFieldState();
}

class _PinCodeFieldState extends State<PinCodeField> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    widget.controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    widget.controller.removeListener(_onTextChanged);
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
    if (widget.onChanged != null) {
      widget.onChanged!(widget.controller.text);
    }

    if (widget.controller.text.length == widget.length) {
      widget.onCompleted(widget.controller.text);
      _focusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(_focusNode);
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 0,
            height: 0,
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              keyboardType: TextInputType.number,
              maxLength: widget.length,
              cursorColor: Colors.transparent,
              showCursor: false,
              decoration: const InputDecoration(
                border: InputBorder.none,
                counterText: '', // Hide the character counter
              ),
              style: const TextStyle(color: Colors.transparent, height: 0),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              widget.length,
                  (index) => _buildPinBox(index),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildPinBox(int index) {
    final String text = widget.controller.text;
    final bool isFocused = text.length == index;
    final bool hasValue = index < text.length;

    final Border border = Border.all(
      color: isFocused
          ? AppColor.primaryColor
          : Colors.white.changeOpacity(0.5),
      width: isFocused ? 2.0 : 1.5,
    );

    return Container(
      width: 55.w,
      height: 60.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.black.changeOpacity(0.2),
        border: border,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: hasValue
          ? Text(
        text[index],
        style: TextStyle(
          fontSize: 24.sp,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      )
          : null,
    );
  }
}
