import 'package:flutter/material.dart';
import 'package:my_app/providers/cart_provider.dart';
import 'package:my_app/routes/app_routes.dart';
import 'package:my_app/utils/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

class CheckoutSummaryScreen extends StatefulWidget {
  const CheckoutSummaryScreen({super.key});

  @override
  State<CheckoutSummaryScreen> createState() => _CheckoutSummaryScreenState();
}

class _CheckoutSummaryScreenState extends State<CheckoutSummaryScreen> {
  bool _isProcessing = false;

  void _placeOrder() async {
    setState(() => _isProcessing = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.read<CartProvider>().clearCart();
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.orderSuccess, (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final currencyFormat = NumberFormat.currency(symbol: '\$');

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout Summary')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Shipping Address'),
            const SizedBox(height: 12),
            _buildInfoCard(
              'Home Address',
              '123 Galactic Way, Sector 7G\nNebula Station, Milky Way',
              Icons.location_on_outlined,
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('Payment Method'),
            const SizedBox(height: 12),
            _buildInfoCard(
              'Visa ending in 4242',
              'Expiry: 12/26',
              Icons.credit_card_outlined,
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('Order Items'),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items.values.toList()[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${item.quantity}x ${item.product.title}', style: const TextStyle(color: AppTheme.mutedLabel)),
                      Text(currencyFormat.format(item.product.price * item.quantity)),
                    ],
                  ),
                );
              },
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total Payment', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  currencyFormat.format(cart.totalAmount),
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.accentSky),
                ),
              ],
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: _isProcessing ? null : _placeOrder,
              child: _isProcessing
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Confirm & Pay'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }

  Widget _buildInfoCard(String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.accentSky),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppTheme.mutedLabel, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }
}
