import 'package:flutter/material.dart';
import 'package:product_listing/home_screen/model/category_product.dart';
import 'package:product_listing/home_screen/model/partnerproductvariant_model.dart';
import 'package:product_listing/home_screen/provider/home_provider.dart';
import 'package:product_listing/home_screen/view/add_tocart_screen.dart';
import 'package:provider/provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final CategoryProduct product;

const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImageIndex = 0;
  PartnerProductVariantDetail? _selectedVariant;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final partnerId = widget.product.partnerList.isNotEmpty
          ? widget.product.partnerList.first.partnerId
          : '1';
      context.read<HomeProvider>().fetchPartnerProductVariants(
            prdId: widget.product.prdId,
            partnerId: partnerId,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final images = product.productImages;

    return Scaffold(
      backgroundColor: Color(0xFFF8F6F0),
      body: Consumer<HomeProvider>(
        builder: (context, provider, _) {
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 340,
                pinned: true,
                backgroundColor: Color(0xFF1A3A2A),
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  Stack(
                    children: [
                      IconButton(
                        icon: Icon(Icons.shopping_cart_outlined,
                            color: Colors.white),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => AddCartScreen()),
                        ),
                      ),
                      if (provider.cartCount > 0)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Color(0xFFE53935),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '${provider.cartCount}',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    children: [
                      PageView.builder(
                        itemCount: images.isEmpty ? 1 : images.length,
                        onPageChanged: (i) =>
                            setState(() => _currentImageIndex = i),
                        itemBuilder: (context, index) {
                          final imgUrl = images.isEmpty
                              ? product.prdImageUrl
                              : images[index].largeImage;
                          return Image.network(
                            imgUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Color(0xFF1A3A2A),
                              child: Icon(Icons.image_not_supported,
                                  color: Colors.white38, size: 64),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                               Color(0xFFF8F6F0).withOpacity(0.9),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (images.length > 1)
                        Positioned(
                          bottom: 12,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              images.length,
                              (i) => AnimatedContainer(
                                duration: Duration(milliseconds: 200),
                                margin:
                                   EdgeInsets.symmetric(horizontal: 3),
                                width: _currentImageIndex == i ? 18 : 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: _currentImageIndex == i
                                      ? Color(0xFF2D7A4F)
                                      : Colors.white54,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
          
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${product.masterCatName} > ${product.catName} > ${product.subCatName}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[500],
                          letterSpacing: 0.3,
                        ),
                      ),
                     SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      product.prdName,
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF1A3A2A),
                                        height: 1.2,
                                      ),
                                    ),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 10,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color: product.productTypeName
                                                        .toLowerCase()
                                                        .contains('veg')
                                                    ? Color(0xFF2D7A4F)
                                                    : Colors.red,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                           SizedBox(width: 5),
                                            Text(
                                              product.productTypeName,
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF1A3A2A),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                               SizedBox(height: 4),
                                Text(
                                  'by ${product.prdBrandName.trim()}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (double.tryParse(product.prdRating) != null &&
                              double.parse(product.prdRating) > 0)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Color(0xFF2D7A4F),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                 Icon(Icons.star,
                                      color: Colors.white, size: 14),
                                 SizedBox(width: 4),
                                  Text(
                                    product.prdRating,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    ' (${product.prdRatingCount})',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                     SizedBox(height: 16),
          
                      Row(
                        children: [
                          Text(
                            '₹${product.prdPrice}',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF2D7A4F),
                            ),
                          ),
                         SizedBox(width: 10),
                          Text(
                            'MRP ₹${product.prdPriceShow}',
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey[500],
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),
                     SizedBox(height: 20),
          
                      if (product.shortDescription.isNotEmpty) ...[
                        Text(
                          product.shortDescription,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),
                       SizedBox(height: 20),
                      ],
          
                     Divider(height: 1, color: Color(0xFFE0E0D0)),
                     SizedBox(height: 20),
          
                     Text(
                        'Available Variants',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A3A2A),
                        ),
                      ),
                     SizedBox(height: 12),
          
                      if (provider.isLoadingVariants)
                       Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(
                              color: Color(0xFF2D7A4F),
                            ),
                          ),
                        )
                      else if (provider.variantError != null)
                        _ErrorWidget(message: provider.variantError!)
                      else if (provider.variants.isEmpty)
                       Center(
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Text('No variants available'),
                          ),
                        )
                      else
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: provider.variants.map((variant) {
                            final isSelected =
                                _selectedVariant?.prdVarId == variant.prdVarId;
                            return GestureDetector(
                              onTap: () {
                                setState(() => _selectedVariant = variant);
                                provider.selectVariant(variant);
                              },
                              child: AnimatedContainer(
                                duration: Duration(milliseconds: 200),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Color(0xFF2D7A4F)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? Color(0xFF2D7A4F)
                                        : Color(0xFFDDDDCC),
                                    width: 1.5,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Color(0xFF2D7A4F)
                                                .withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: Offset(0, 3),
                                          )
                                        ]
                                      : null,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      variant.prdVarName.trim(),
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: isSelected
                                            ? Colors.white
                                            : Color(0xFF1A3A2A),
                                      ),
                                    ),
                                   SizedBox(height: 4),
                                    Text(
                                      '₹${variant.prdVarPrice}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? Colors.white
                                            : Color(0xFF2D7A4F),
                                      ),
                                    ),
                                   SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.inventory_2_outlined,
                                          size: 11,
                                          color: isSelected
                                              ? Colors.white70
                                              : Colors.grey[500],
                                        ),
                                       SizedBox(width: 3),
                                        Text(
                                          '${variant.remainingQuantity} left',
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: isSelected
                                                ? Colors.white70
                                                : Colors.grey[500],
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (variant.activeStatus.isNotEmpty) ...[
                                     SizedBox(height: 2),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.white.withOpacity(0.2)
                                              : Color(0xFFE8F5EE),
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          variant.activeStatus,
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: isSelected
                                                ? Colors.white
                                                : Color(0xFF2D7A4F),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                    ]
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
          
                     SizedBox(height: 24),
                     Divider(height: 1, color: Color(0xFFE0E0D0)),
                     SizedBox(height: 20),
          
                     Text(
                        'Sold By',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A3A2A),
                        ),
                      ),
                     SizedBox(height: 12),
                      ...product.partnerList.map((partner) => Container(
                            margin: EdgeInsets.only(bottom: 10),
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border(
                                left: BorderSide(
                                  color: Color(0xFF2D7A4F),
                                  width: 3,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE8F5EE),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(Icons.store_outlined,
                                      color: Color(0xFF2D7A4F)),
                                ),
                               SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        partner.businessName,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 14,
                                          color: Color(0xFF1A3A2A),
                                        ),
                                      ),
                                      Text(
                                        '${partner.ptrPrdVariantList.length} variants available',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[500],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                               Icon(Icons.verified,
                                    color: Color(0xFF2D7A4F), size: 18),
                              ],
                            ),
                          )),
          
                     SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar: Consumer<HomeProvider>(
        builder: (context, provider, _) {
          final variant = _selectedVariant;
          return Container(
            padding: EdgeInsets.fromLTRB(20, 12, 20, 28),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                if (variant != null) ...[
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        variant.prdVarName.trim(),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        '₹${variant.prdVarPrice}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A3A2A),
                        ),
                      ),
                    ],
                  ),
                 SizedBox(width: 16),
                ],
                Expanded(
                  child: ElevatedButton(
                    onPressed: variant == null
                        ? null
                        : () {
                            provider.addToCart(
                              product: product,
                              variant: variant,
                            );
                            ScaffoldMessenger.of(context)
                                .hideCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  '${product.prdName} (${variant.prdVarName.trim()}) added!',
                                ),
                                backgroundColor: Color(0xFF1A3A2A),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                                action: SnackBarAction(
                                  label: 'View Cart',
                                  textColor: Color(0xFF6EE7A0),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => AddCartScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF2D7A4F),
                      disabledBackgroundColor: Colors.grey[300],
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(
                      variant == null ? 'Select a Variant' : 'Add to Cart',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ErrorWidget extends StatelessWidget {
  final String message;
 _ErrorWidget({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red[200]!),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: Colors.red[400]),
         SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: Colors.red[700]),
            ),
          ),
        ],
      ),
    );
  }
}