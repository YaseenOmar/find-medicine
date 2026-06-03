import 'package:find_medicine/Helpers/snack_bar_helper.dart';
import 'package:get/get.dart';

// نموذج لبيانات الدواء
class Medicine {
  final String name;
  final String imageUrl;
  final String price;
  int quantity;

  Medicine({
    required this.name,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
  });
}

class CartController extends GetxController {
  var cartItems = <Medicine>[].obs;

  void addToCart(Medicine product) {
    var existingItemIndex =
    cartItems.indexWhere((item) => item.name == product.name);

    if (existingItemIndex != -1) {
      cartItems[existingItemIndex].quantity++;
     // cartItems.refresh();
    } else {
      cartItems.add(product);
    }
    update();

    SnackBarHelper.showSnackBar(message: "'${product.name}' تمت إضافته بنجاح!",);

  }

  // دالة لزيادة كمية منتج
  void incrementItem(Medicine product) {
    product.quantity++;
  //  cartItems.refresh(); // ضرورية لـ Obx
    update(); // ضرورية لـ GetBuilder
  }

  // دالة لإنقاص كمية منتج
  void decrementItem(Medicine product) {
    // إذا كانت الكمية أكبر من 1، نقصها
    if (product.quantity > 1) {
      product.quantity--;
    }
    // إذا كانت الكمية 1، قم بحذف المنتج من السلة
    else {
      cartItems.remove(product);
    }
  //  cartItems.refresh(); // ضرورية لـ Obx بعد تغيير الكمية
    update(); // ضرورية لـ GetBuilder في كل الحالات (تغيير كمية أو حذف)
  }

  // دالة لحذف منتج بالكامل (يمكن استخدامها لزر الحذف مثلاً)
  void removeItem(Medicine product) {

  //  cartItems.refresh();
    cartItems.remove(product);
    // لا حاجة لـ refresh() هنا لأن .remove() تغيير مباشر على القائمة
    update(); // لكن update() لا تزال مهمة لـ GetBuilder
  }
}
