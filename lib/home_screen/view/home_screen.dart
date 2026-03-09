import 'package:flutter/material.dart';
import 'package:product_listing/home_screen/model/category_product.dart';
import 'package:product_listing/home_screen/provider/home_provider.dart';
import 'package:product_listing/home_screen/view/add_tocart_screen.dart';
import 'package:product_listing/home_screen/view/productdetail_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static String _catId = '655';
  static String _cityId = '42';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().fetchCategoryProductList(
        catId: _catId,
        cityId: _cityId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F6F0),
      body: Consumer<HomeProvider>(
        builder: (context, provider, _) {
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 120,
                floating: false,
                pinned: true,
                backgroundColor: Color(0xFF1A3A2A),
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: EdgeInsets.only(
                    left: 20,
                    bottom: 16,
                    right: 20,
                  ),
                  title: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deshizon',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Text(
                        'Diabetes Care · Ayurveda',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white60,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF1A3A2A), Color(0xFF2D7A4F)],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -20,
                          top: -20,
                          child: Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.05),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 40,
                          bottom: -30,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.04),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  IconButton(
                    icon: Icon(Icons.search, color: Colors.white),
                    onPressed: () {},
                  ),
                  Stack(
                    children: [IconButton(
                      icon: Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.white,
                        
                      ),
                      
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AddCartScreen()),
                        );
                        
                      },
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
                ]),
                ],
              ),
              SliverToBoxAdapter(
                child: Consumer<HomeProvider>(
                  builder: (context, provider, _) {
                    if (provider.products.isEmpty) return SizedBox();
                    final first = provider.products.first;
                    return Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F5EE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                         Icon(
                            Icons.category_outlined,
                            color: Color(0xFF2D7A4F),
                            size: 18,
                          ),
                         SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${first.masterCatName} > ${first.catName} > ${first.subCatName}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF1A3A2A),
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF2D7A4F),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${provider.products.length} items',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Consumer<HomeProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoadingProducts) {
                    return SliverFillRemaining(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(color: Color(0xFF2D7A4F)),
                            SizedBox(height: 16),
                            Text(
                              'Loading products...',
                              style: TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  if (provider.productError != null) {
                    return SliverFillRemaining(
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.wifi_off_outlined,
                                color: Colors.grey[400],
                                size: 64,
                              ),
                             SizedBox(height: 16),
                              Text(
                                provider.productError!,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                             SizedBox(height: 20),
                              ElevatedButton.icon(
                                onPressed: () => provider.fetchCategoryProductList(
                                  catId: _catId,
                                  cityId: _cityId,
                                ),
                                icon: Icon(Icons.refresh),
                                label: Text('Retry'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF2D7A4F),
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }
                  if (provider.products.isEmpty) {
                    return SliverFillRemaining(
                      child: Center(child: Text('No products found')),
                    );
                  }
                  return SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.68,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return _ProductCard(product: provider.products[index]);
                      }, childCount: provider.products.length),
                    ),
                  );
                },
              ),
             SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          );
        }
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final CategoryProduct product;
 const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final discount = _calcDiscount();

    return GestureDetector(
      onTap: () {
        context.read<HomeProvider>().selectProduct(product);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChangeNotifierProvider.value(
              value: context.read<HomeProvider>(),
              child: ProductDetailScreen(product: product),
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: double.infinity,
                      child: Image.network(
                        product.prdImageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: Color(0xFFE8F5EE),
                          child: Icon(
                            Icons.image_outlined,
                            color: Color(0xFF2D7A4F),
                            size: 40,
                          ),
                        ),
                        loadingBuilder: (_, child, progress) {
                          if (progress == null) return child;
                          return Container(
                            color: Color(0xFFF0F0E8),
                            child: Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF2D7A4F),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  if (discount > 0)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFFE53935),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '$discount% OFF',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color:
                              product.productTypeName.toLowerCase().contains(
                                'veg',
                              )
                              ? Color(0xFF2D7A4F)
                              : Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.prdName,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A3A2A),
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                   SizedBox(height: 3),
                    Text(
                      product.prdBrandName.trim(),
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                   Spacer(),
                    Row(
                      children: [
                        Text(
                          '₹${product.prdPrice}',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF2D7A4F),
                          ),
                        ),
                       SizedBox(width: 5),
                        Text(
                          '₹${product.prdPriceShow}',
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[400],
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                   SizedBox(height: 4),
                    if (product.partnerList.isNotEmpty &&
                        product.partnerList.first.ptrPrdVariantList.isNotEmpty)
                      Text(
                        '${product.partnerList.first.ptrPrdVariantList.length} variants',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF2D7A4F),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _calcDiscount() {
    final mrp = double.tryParse(product.prdPriceShow) ?? 0;
    final price = double.tryParse(product.prdPrice) ?? 0;
    if (mrp <= 0 || price <= 0 || price >= mrp) return 0;
    return (((mrp - price) / mrp) * 100).round();
  }
}
