import 'package:find_medicine/Controllers/cart_controller.dart';
import 'package:find_medicine/Extensions/sized_box_extension.dart';
import 'package:find_medicine/Helpers/navigator_helper.dart';
import 'package:find_medicine/Views/Cart/Widgets/cart_item_card.dart';
import 'package:find_medicine/Views/Cart/Widgets/order_summary_card.dart';
import 'package:find_medicine/Views/Cart/payment_screen.dart';
import 'package:find_medicine/Views/Home/Widgets/product_details_screen.dart';
import 'package:find_medicine/Widgets/custom_elevated_button.dart';
import 'package:find_medicine/Widgets/pharmacy_app_bar.dart';
import 'package:find_medicine/l10n/app_tr_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool _isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PharmacyAppBar(title: AppTR.t.cart, showBack: false),
      body: GetBuilder<CartController>(
        builder: (cartController) {
          return ListView.separated(
            itemCount: cartController.cartItems.length,
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            itemBuilder: (context, index) => InkWell(
              onTap: () => NavigatorHelper.jump(to: () => ProductDetailsScreen(

              )),
              child: CartItemCard(
                  item: cartController.cartItems[index],
              ),
            ),
            separatorBuilder: (context, index) => 8.height,
          );
        }
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsetsDirectional.only(
          start: 12.w,
          end: 12.w,
          bottom: 36.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            OrderSummaryCard(),
            4.height,
            CustomElevatedButton(
              buttonName: AppTR.t.checkout,
              isLoading: _isLoading,
              onPressed: () async => await _checkout(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkout() async {
    setState(() => _isLoading = true);

    try {
      NavigatorHelper.jump(to: () => PaymentScreen());
    } catch (e) {
      print(e);
    }
    setState(() {
      _isLoading = false;
    });
  }
}
