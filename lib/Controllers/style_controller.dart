import 'package:get/get.dart';

class StyleController extends GetxController {
  /// Main Screen Index
  int _mainIndex = 0;

  int get index => _mainIndex;

  set index(int __) => [_mainIndex = __, update()];
}
