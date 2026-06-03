import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/styles_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:find_medicine/Consts/app_color.dart';
import 'package:find_medicine/Widgets/borders.dart';

class TextInputField extends StatefulWidget {
  final String? hintText;
  final String? label;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final bool obscure;
  final TextEditingController controller;
  final Widget? prefixImage;
  final bool readOnly;
  final VoidCallback? onTapField;
  final bool isSearch;
  final Color hintColor;
  final Color labelColor;
  final Function(String)? onChanged;
  final Function(String __)? onSubmit;

  const TextInputField({
    super.key,
    this.hintText,
    this.label,
    this.inputType,
    this.inputAction,
    this.obscure = false,
    required this.controller,
    this.prefixImage,
    this.readOnly = false,
    this.onTapField,
    this.isSearch = false,
    this.hintColor = Colors.grey,
    this.labelColor = Colors.white,
    this.onChanged,
    this.onSubmit,
  });

  @override
  State<TextInputField> createState() => _TextInputFieldState();
}

class _TextInputFieldState extends State<TextInputField> {
  late bool showPassword = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if(widget.label != null)...[
          Text(
            widget.label ??"",
            style: TextStyle(
              color: widget.labelColor.changeOpacity(0.9),
              fontWeight: FontWeight.w500,
              fontSize: 14.sp,
            ),
          ),
          4.height,
        ],

        TextField(
          controller: widget.controller,
          obscureText: widget.obscure ? showPassword : false,
          readOnly: widget.readOnly || widget.onTapField != null,
          onTap: widget.onTapField,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmit,
          keyboardType: widget.inputType,
          textInputAction: widget.inputAction,
          cursorColor: Colors.black,

          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            filled: widget.isSearch,
            fillColor: widget.isSearch ? AppColor.containerColorLight : null,
            border: buildOutlineInputBorder(),
            enabledBorder: buildOutlineInputBorder(),
            focusedBorder: buildOutlineInputBorder(color: AppColor.primaryColor),
            prefixIcon: widget.isSearch
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Icon(Icons.search, color: Colors.grey),
                  )
                : (widget.prefixImage != null
                      ? SizedBox(
                          width: 20.w,
                          height: 20.h,
                          child: widget.prefixImage,
                        )
                      : null),
            suffixIcon: widget.obscure
                ? InkWell(
                    onTap: widget.readOnly
                        ? null
                        : () => setState(() => showPassword = !showPassword),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Icon(
                        showPassword ? Icons.visibility : Icons.visibility_off,
                      ),
                    ),
                  )
                : null,
            hintText: widget.hintText,
            hintStyle: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: widget.hintColor,
            ),
          ),
        ),
      ],
    );
  }
}
