import 'package:product_listing/home_screen/model/category_product.dart';
import 'package:product_listing/home_screen/model/partnerproductvariant_model.dart';

class CartItem {
  final CategoryProduct product;
  final PartnerProductVariantDetail variant;
  int quantity;

  CartItem({
    required this.product,
    required this.variant,
    this.quantity = 1,
  });

  double get totalPrice =>
      (double.tryParse(variant.prdVarPrice) ?? 0) * quantity;

  String get uniqueKey => '${product.prdId}_${variant.prdVarId}';
}