class CategoryProductResponse {
  final bool isSuccess;
  final String message;
  final List<CategoryProduct> data;

  CategoryProductResponse({
    required this.isSuccess,
    required this.message,
    required this.data,
  });

  factory CategoryProductResponse.fromJson(Map<String, dynamic> json) {
    return CategoryProductResponse(
      isSuccess: json['IsSuccess'] ?? false,
      message: json['Message'] ?? '',
      data: (json['Data'] as List<dynamic>?)
              ?.map((e) => CategoryProduct.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class CategoryProduct {
  final String masterCatId;
  final String masterCatName;
  final String catId;
  final String catName;
  final String subCatId;
  final String subCatName;
  final String prdId;
  final String prdName;
  final String prdPriceShow;
  final String prdPrice;
  final String prdImageUrl;
  final String prdBrandId;
  final String prdBrandName;
  final String productTypeId;
  final String productTypeName;
  final String productTypeImageUrl;
  final String prdRating;
  final String prdRatingCount;
  final String shortDescription;
  final String longDescription;
  final List<ProductImage> productImages;
  final List<Partner> partnerList;

  CategoryProduct({
    required this.masterCatId,
    required this.masterCatName,
    required this.catId,
    required this.catName,
    required this.subCatId,
    required this.subCatName,
    required this.prdId,
    required this.prdName,
    required this.prdPriceShow,
    required this.prdPrice,
    required this.prdImageUrl,
    required this.prdBrandId,
    required this.prdBrandName,
    required this.productTypeId,
    required this.productTypeName,
    required this.productTypeImageUrl,
    required this.prdRating,
    required this.prdRatingCount,
    required this.shortDescription,
    required this.longDescription,
    required this.productImages,
    required this.partnerList,
  });

  factory CategoryProduct.fromJson(Map<String, dynamic> json) {
    return CategoryProduct(
      masterCatId: json['MasterCatId'] ?? '',
      masterCatName: json['MasterCatName'] ?? '',
      catId: json['CatId'] ?? '',
      catName: json['CatName'] ?? '',
      subCatId: json['SubCatId'] ?? '',
      subCatName: json['SubCatName'] ?? '',
      prdId: json['PrdId'] ?? '',
      prdName: json['PrdName'] ?? '',
      prdPriceShow: json['PrdPriceShow'] ?? '',
      prdPrice: json['PrdPrice'] ?? '',
      prdImageUrl: json['PrdImageUrl'] ?? '',
      prdBrandId: json['PrdBrandId'] ?? '',
      prdBrandName: json['PrdBrandName'] ?? '',
      productTypeId: json['ProductTypeId'] ?? '',
      productTypeName: json['ProductTypeName'] ?? '',
      productTypeImageUrl: json['ProductTypeImageurl'] ?? '',
      prdRating: json['PrdRating'] ?? '0.00',
      prdRatingCount: json['PrdratingCount'] ?? '0',
      shortDescription: json['ShortDescription'] ?? '',
      longDescription: json['LongDescription'] ?? '',
      productImages: (json['ProductImages'] as List<dynamic>?)
              ?.map((e) => ProductImage.fromJson(e))
              .toList() ??
          [],
      partnerList: (json['PartnerList'] as List<dynamic>?)
              ?.map((e) => Partner.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class ProductImage {
  final String imageId;
  final String smlImage;
  final String largeImage;

  ProductImage({
    required this.imageId,
    required this.smlImage,
    required this.largeImage,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      imageId: json['ImageId'] ?? '',
      smlImage: json['SmlImage'] ?? '',
      largeImage: json['LargeImage'] ?? '',
    );
  }
}

class Partner {
  final String partnerId;
  final String businessName;
  final List<PartnerProductVariant> ptrPrdVariantList;

  Partner({
    required this.partnerId,
    required this.businessName,
    required this.ptrPrdVariantList,
  });

  factory Partner.fromJson(Map<String, dynamic> json) {
    return Partner(
      partnerId: json['PartnerId'] ?? '',
      businessName: json['BusinessName'] ?? '',
      ptrPrdVariantList: (json['PtrPrdvariantList'] as List<dynamic>?)
              ?.map((e) => PartnerProductVariant.fromJson(e))
              .toList() ??
          [],
    );
  }
}

class PartnerProductVariant {
  final String prdVarId;
  final String prdVarPriceShow;
  final String prdVarPrice;
  final String prdVarName;
  final String remainingQuantity;

  PartnerProductVariant({
    required this.prdVarId,
    required this.prdVarPriceShow,
    required this.prdVarPrice,
    required this.prdVarName,
    required this.remainingQuantity,
  });

  factory PartnerProductVariant.fromJson(Map<String, dynamic> json) {
    return PartnerProductVariant(
      prdVarId: json['PrdVarId'] ?? '',
      prdVarPriceShow: json['PrdVarPriceShow'] ?? '',
      prdVarPrice: json['PrdVarPrice'] ?? '',
      prdVarName: json['PrdVarName'] ?? '',
      remainingQuantity: json['RemainingQuantity'] ?? '0',
    );
  }
}