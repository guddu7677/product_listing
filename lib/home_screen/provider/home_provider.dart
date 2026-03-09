import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:product_listing/home_screen/model/addtocart_model.dart';
import 'package:product_listing/home_screen/model/category_product.dart';
import 'package:product_listing/home_screen/model/partnerproductvariant_model.dart';

class HomeProvider extends ChangeNotifier {
  static const String baseUrl = "https://www.deshizon.com/api/";


  bool _isLoadingProducts = false;
  bool _isLoadingVariants = false;
  String? _productError;
  String? _variantError;

  List<CategoryProduct> _products = [];
  List<PartnerProductVariantDetail> _variants = [];

  CategoryProduct? _selectedProduct;
  PartnerProductVariantDetail? _selectedVariant;

  final List<CartItem> _cartItems = [];


  bool get isLoadingProducts => _isLoadingProducts;
  bool get isLoadingVariants => _isLoadingVariants;
  String? get productError => _productError;
  String? get variantError => _variantError;
  List<CategoryProduct> get products => _products;
  List<PartnerProductVariantDetail> get variants => _variants;
  CategoryProduct? get selectedProduct => _selectedProduct;
  PartnerProductVariantDetail? get selectedVariant => _selectedVariant;

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get cartTotal =>
      _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);


  Future<void> fetchCategoryProductList({
    required String catId,
    required String cityId,
  }) async {
    _isLoadingProducts = true;
    _productError = null;
    notifyListeners();

    try {
      final uri = Uri.parse(
          '${baseUrl}Fetch_Category_ProductList?CatId=$catId&CityId=$cityId');

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final result = CategoryProductResponse.fromJson(json);

        if (result.isSuccess) {
          _products = result.data;
        } else {
          _productError = result.message;
        }
      } else {
        _productError = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      _productError = 'Network error: $e';
    } finally {
      _isLoadingProducts = false;
      notifyListeners();
    }
  }


  Future<void> fetchPartnerProductVariants({
    required String prdId,
    required String partnerId,
  }) async {
    _isLoadingVariants = true;
    _variantError = null;
    notifyListeners();

    try {
      final uri = Uri.parse(
          '${baseUrl}Fetch_PartnerProductvariant_By_PrdId?PrdId=$prdId&PartnerId=$partnerId');
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final result = PartnerProductVariantResponse.fromJson(json);

        if (result.isSuccess) {
          _variants = result.data;
        } else {
          _variantError = result.message;
        }
      } else {
        _variantError = 'Server error: ${response.statusCode}';
      }
    } catch (e) {
      _variantError = 'Network error: $e';
    } finally {
      _isLoadingVariants = false;
      notifyListeners();
    }
  }


  void selectProduct(CategoryProduct product) {
    _selectedProduct = product;
    _variants = [];
    _selectedVariant = null;
    notifyListeners();
  }

  void selectVariant(PartnerProductVariantDetail variant) {
    _selectedVariant = variant;
    notifyListeners();
  }

  void clearSelectedProduct() {
    _selectedProduct = null;
    _variants = [];
    _selectedVariant = null;
    notifyListeners();
  }


  void addToCart({
    required CategoryProduct product,
    required PartnerProductVariantDetail variant,
  }) {
    final key = '${product.prdId}_${variant.prdVarId}';
    final existingIndex =
        _cartItems.indexWhere((item) => item.uniqueKey == key);

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(CartItem(product: product, variant: variant));
    }
    notifyListeners();
  }

  void increaseQuantity(String uniqueKey) {
    final index = _cartItems.indexWhere((item) => item.uniqueKey == uniqueKey);
    if (index >= 0) {
      _cartItems[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String uniqueKey) {
    final index = _cartItems.indexWhere((item) => item.uniqueKey == uniqueKey);
    if (index >= 0) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  void removeFromCart(String uniqueKey) {
    _cartItems.removeWhere((item) => item.uniqueKey == uniqueKey);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}