import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Views/Blog/Widgets/blog_item.dart';
import 'package:find_medicine/Views/Blog/blog_details_screen.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BlogScreen extends StatefulWidget {
  const BlogScreen({super.key});

  @override
  State<BlogScreen> createState() => _BlogScreenState();
}

class _BlogScreenState extends State<BlogScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.blog),
      body: ListView.separated(
        itemCount: 20,
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
        itemBuilder: (context, index) => InkWell(
          onTap: () => NavigatorHelper.jump(to: () => BlogDetailsScreen()),
          child: BlogItem(),
        ),
        separatorBuilder: (context, index) => 8.height,
      ),
    );
  }
}
