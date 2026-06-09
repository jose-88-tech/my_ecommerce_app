import 'package:flutter/material.dart';
import 'package:my_app/providers/auth_provider.dart';
import 'package:my_app/providers/cart_provider.dart';
import 'package:my_app/providers/catalog_provider.dart';
import 'package:my_app/routes/app_routes.dart';
import 'package:my_app/utils/app_theme.dart';
import 'package:my_app/widgets/product_card.dart';
import 'package:provider/provider.dart';

class HomeCatalogScreen extends StatefulWidget {
  const HomeCatalogScreen({super.key});

  @override
  State<HomeCatalogScreen> createState() => _HomeCatalogScreenState();
}

class _HomeCatalogScreenState extends State<HomeCatalogScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CatalogProvider>().loadProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<CatalogProvider>();
    final cart = context.watch<CartProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(auth.currentUser?.name ?? 'Guest'),
              accountEmail: Text(auth.currentUser?.email ?? ''),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: AppTheme.accentSky,
                child: Icon(Icons.person, color: AppTheme.primarySlate),
              ),
              decoration: const BoxDecoration(color: AppTheme.surfaceCard),
            ),
            ListTap(
              icon: Icons.home,
              title: 'Home',
              onTap: () => Navigator.pop(context),
            ),
            ListTap(
              icon: Icons.shopping_cart,
              title: 'My Cart',
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.cart);
              },
            ),
            const Divider(),
            ListTap(
              icon: Icons.logout,
              title: 'Logout',
              onTap: () {
                auth.logout();
                Navigator.pushNamedAndRemoveUntil(context, AppRoutes.gateway, (route) => false);
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('Orbit Marketplace'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
                icon: const Icon(Icons.shopping_cart_outlined),
              ),
              if (cart.itemCount > 0)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: AppTheme.errorRed,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      cart.itemCount.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: catalog.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildCategoryStrip(catalog),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: catalog.products.length,
                    itemBuilder: (context, index) {
                      return ProductCard(product: catalog.products[index]);
                    },
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildCategoryStrip(CatalogProvider catalog) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: catalog.categories.length,
        itemBuilder: (context, index) {
          final category = catalog.categories[index];
          final isSelected = catalog.selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (_) => catalog.setCategory(category),
              selectedColor: AppTheme.accentSky,
              labelStyle: TextStyle(
                color: isSelected ? AppTheme.primarySlate : AppTheme.whiteText,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }
}

class ListTap extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const ListTap({super.key, required this.icon, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.accentSky),
      title: Text(title),
      onTap: onTap,
    );
  }
}
