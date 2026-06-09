import 'package:flutter/material.dart';
import 'package:my_app/routes/app_routes.dart';
import 'package:my_app/screens/auth/gateway_screen.dart';
import 'package:my_app/screens/auth/login_screen.dart';
import 'package:my_app/screens/auth/register_screen.dart';
import 'package:my_app/screens/shop/home_catalog_screen.dart';
import 'package:my_app/screens/shop/product_details_screen.dart';
import 'package:my_app/screens/shop/cart_screen.dart';
import 'package:my_app/screens/checkout/checkout_summary_screen.dart';
import 'package:my_app/screens/checkout/order_success_screen.dart';
import 'package:my_app/models/product_model.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.gateway:
        return MaterialPageRoute(builder: (_) => const GatewayScreen());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeCatalogScreen());
      case AppRoutes.productDetails:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsScreen(product: product),
        );
      case AppRoutes.cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case AppRoutes.checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutSummaryScreen());
      case AppRoutes.orderSuccess:
        return MaterialPageRoute(builder: (_) => const OrderSuccessScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Page not found')),
      );
    });
  }
}
