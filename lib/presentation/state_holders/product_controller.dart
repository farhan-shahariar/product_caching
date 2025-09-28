import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../../data/model/network_response.dart';
import '../../data/model/product_model.dart';
import '../../data/services/network_caller.dart';
import '../../data/utils/urls.dart';


class ProductController extends GetxController {
  bool _inProgress = false;
  bool get inProgress => _inProgress;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;
  List<ProductModel> _productList = [];
  List<ProductModel> get productList => _productList;

  final Box<ProductModel> _productBox = Hive.box<ProductModel>('productBox');


  Future<void> getProducts() async {
    _inProgress = true;
    update();
    NetworkResponse response = await NetworkCaller().getRequest(
      url: Urls.productsUrl,
    );
    if (response.isSuccess) {

      if (response.responseData is List) {
        _errorMessage = null;
        _productList = (response.responseData as List)
            .map((e) => ProductModel.fromJson(e))
            .toList();
        _productBox.clear();
        _productBox.addAll(_productList);
      } else {
        if(_productBox.isNotEmpty){
          _productList = _productBox.values.toList();
          _errorMessage = null;
        }
      }
    } else {
      _errorMessage = response.errorMessage;
      _productList = [];
    }
    _inProgress = false;
    update();
  }

}
