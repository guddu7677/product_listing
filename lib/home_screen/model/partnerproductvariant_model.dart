
class PartnerProductVariantDetail {
  final String prdName;
  final String ptnrPrdVarId;
  final String ptnrPrdId;
  final String prdVarId;
  final String prdVarPriceShow;
  final String prdVarPrice;
  final String activeStatus;
  final String prdVarName;
  final String availableQuantity;
  final String remainingQuantity;

  PartnerProductVariantDetail({
    required this.prdName,
    required this.ptnrPrdVarId,
    required this.ptnrPrdId,
    required this.prdVarId,
    required this.prdVarPriceShow,
    required this.prdVarPrice,
    required this.activeStatus,
    required this.prdVarName,
    required this.availableQuantity,
    required this.remainingQuantity,
  });

  factory PartnerProductVariantDetail.fromJson(Map<String, dynamic> json) {
    return PartnerProductVariantDetail(
      prdName: json['PrdName'] ?? '',
      ptnrPrdVarId: json['PtnrPrdVarId'] ?? '',
      ptnrPrdId: json['PtnrPrdId'] ?? '',
      prdVarId: json['PrdVarId'] ?? '',
      prdVarPriceShow: json['PrdVarPriceShow'] ?? '',
      prdVarPrice: json['PrdVarPrice'] ?? '',
      activeStatus: json['ActiveStatus'] ?? '',
      prdVarName: json['PrdVarName'] ?? '',
      availableQuantity: json['AvailableQuantity'] ?? '0',
      remainingQuantity: json['RemainingQuantity'] ?? '0',
    );
  }
}