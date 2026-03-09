import 'package:flutter/material.dart';
import 'package:product_listing/home_screen/model/addtocart_model.dart';
import 'package:product_listing/home_screen/provider/home_provider.dart';
import 'package:provider/provider.dart';

class AddCartScreen extends StatelessWidget {
 const AddCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFFF8F6F0),
      appBar: AppBar(
        backgroundColor:  Color(0xFF1A3A2A),
        foregroundColor: Colors.white,
        title: Consumer<HomeProvider>(
          builder: (context, provider, _) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'My Cart',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              if (provider.cartCount > 0)
                Text(
                  '${provider.cartCount} item${provider.cartCount > 1 ? 's' : ''}',
                  style:  TextStyle(
                    fontSize: 12,
                    color: Colors.white60,
                    fontWeight: FontWeight.w400,
                  ),
                ),
            ],
          ),
        ),
        actions: [
          Consumer<HomeProvider>(
            builder: (context, provider, _) {
              if (provider.cartItems.isEmpty) return  SizedBox();
              return TextButton.icon(
                onPressed: () => _showClearDialog(context, provider),
                icon:  Icon(Icons.delete_outline,
                    color: Colors.white60, size: 18),
                label:  Text(
                  'Clear',
                  style: TextStyle(color: Colors.white60, fontSize: 13),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<HomeProvider>(
        builder: (context, provider, _) {
          if (provider.cartItems.isEmpty) {
            return _EmptyCartWidget();
          }
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding:  EdgeInsets.all(16),
                  itemCount: provider.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = provider.cartItems[index];
                    return _CartItemCard(item: item);
                  },
                ),
              ),
              _OrderSummary(provider: provider),
            ],
          );
        },
      ),
    );
  }

  void _showClearDialog(BuildContext context, HomeProvider provider) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title:  Text('Clear Cart?',
            style: TextStyle(
                fontWeight: FontWeight.w700, color: Color(0xFF1A3A2A))),
        content:  Text('All items will be removed from your cart.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:  Text('Cancel',
                style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              provider.clearCart();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:  Color(0xFFE53935),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child:  Text('Clear',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
 const _CartItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.uniqueKey),
      direction: DismissDirection.endToStart,
      background: Container(
        margin:  EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color:  Color(0xFFE53935),
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding:  EdgeInsets.only(right: 20),
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.delete_outline, color: Colors.white, size: 26),
            SizedBox(height: 4),
            Text('Remove',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ),
      onDismissed: (_) {
        context.read<HomeProvider>().removeFromCart(item.uniqueKey);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${item.product.prdName} removed from cart'),
            backgroundColor:  Color(0xFF1A3A2A),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            duration:  Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        margin:  EdgeInsets.only(bottom: 12),
        padding:  EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset:  Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                item.product.prdImageUrl,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 72,
                  height: 72,
                  color:  Color(0xFFE8F5EE),
                  child:  Icon(Icons.image_outlined,
                      color: Color(0xFF2D7A4F)),
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.prdName,
                    style:  TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A3A2A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 3),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color:  Color(0xFFE8F5EE),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      item.variant.prdVarName.trim(),
                      style:  TextStyle(
                        fontSize: 11,
                        color: Color(0xFF2D7A4F),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '₹${item.variant.prdVarPrice}',
                        style:  TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2D7A4F),
                        ),
                      ),
                      Text(
                        ' / unit',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '₹${item.totalPrice.toStringAsFixed(2)}',
                  style:  TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1A3A2A),
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color:  Color(0xFFF0F0E8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _QtyButton(
                        icon: Icons.remove,
                        onTap: () => context
                            .read<HomeProvider>()
                            .decreaseQuantity(item.uniqueKey),
                      ),
                      Padding(
                        padding:  EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          '${item.quantity}',
                          style:  TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1A3A2A),
                          ),
                        ),
                      ),
                      _QtyButton(
                        icon: Icons.add,
                        onTap: () => context
                            .read<HomeProvider>()
                            .increaseQuantity(item.uniqueKey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
 const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color:  Color(0xFF2D7A4F),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 16),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  final HomeProvider provider;
 const _OrderSummary({required this.provider});

  @override
  Widget build(BuildContext context) {
    final subtotal = provider.cartTotal;
   const deliveryFee = 40.0;
    final total = subtotal + deliveryFee;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:  BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset:  Offset(0, -5),
          ),
        ],
      ),
      padding:  EdgeInsets.fromLTRB(20, 20, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A3A2A),
            ),
          ),
          SizedBox(height: 14),
          _SummaryRow(
              label: 'Subtotal (${provider.cartCount} items)',
              value: '₹${subtotal.toStringAsFixed(2)}'),
          SizedBox(height: 6),
          _SummaryRow(
              label: 'Delivery Fee', value: '₹${deliveryFee.toStringAsFixed(2)}'),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(height: 1, color: Color(0xFFE0E0D0)),
          ),
          _SummaryRow(
            label: 'Total',
            value: '₹${total.toStringAsFixed(2)}',
            isBold: true,
          ),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Order placed! Total: ₹${total.toStringAsFixed(2)}'),
                    backgroundColor:  Color(0xFF2D7A4F),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:  Color(0xFF2D7A4F),
                padding:  EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                'Proceed to Checkout  ₹${total.toStringAsFixed(2)}',
                style:  TextStyle(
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
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

 const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 15 : 13,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: isBold ?  Color(0xFF1A3A2A) : Colors.grey[600],
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 13,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold ?  Color(0xFF2D7A4F) :  Color(0xFF1A3A2A),
          ),
        ),
      ],
    );
  }
}

class _EmptyCartWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:  EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color:  Color(0xFFE8F5EE),
                shape: BoxShape.circle,
              ),
              child:  Icon(
                Icons.shopping_cart_outlined,
                size: 60,
                color: Color(0xFF2D7A4F),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Your cart is empty',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A3A2A),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Add products to your cart to\nstart shopping',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
                height: 1.5,
              ),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor:  Color(0xFF2D7A4F),
                padding:  EdgeInsets.symmetric(
                    horizontal: 32, vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child:  Text(
                'Browse Products',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}