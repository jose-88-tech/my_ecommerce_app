import 'package:my_app/models/product_model.dart';

class ProductService {
  Future<List<ProductModel>> fetchProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      ProductModel(
        id: 'p1',
        title: 'Orbit Pro Smartphone',
        description: 'Experience the next generation of mobile computing with the Orbit Pro. Featuring a stunning AMOLED display and the fastest chip in the market.',
        price: 999.99,
        imageUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?q=80&w=1000',
        category: 'Electronics',
        rating: 4.8,
      ),
      ProductModel(
        id: 'p2',
        title: 'Nebula Noise-Cancelling Headphones',
        description: 'Lose yourself in the music with industry-leading active noise cancellation. 40 hours of battery life and premium comfort.',
        price: 349.99,
        imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=1000',
        category: 'Audio',
        rating: 4.9,
      ),
      ProductModel(
        id: 'p3',
        title: 'Cosmos Smartwatch Series 7',
        description: 'Track your health, receive notifications, and stay connected on the go. Waterproof up to 50 meters.',
        price: 249.99,
        imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?q=80&w=1000',
        category: 'Wearables',
        rating: 4.7,
      ),
      ProductModel(
        id: 'p4',
        title: 'Quantum Mechanical Keyboard',
        description: 'Customizable RGB lighting, tactile mechanical switches, and ultra-responsive performance for gaming and typing.',
        price: 129.99,
        imageUrl: 'https://images.unsplash.com/photo-1511467687858-23d96c32e4ae?q=80&w=1000',
        category: 'Accessories',
        rating: 4.6,
      ),
      ProductModel(
        id: 'p5',
        title: 'Stellar Ultra-Wide Monitor',
        description: 'Expand your productivity and gaming with this 34-inch curved monitor. 144Hz refresh rate and HDR support.',
        price: 599.99,
        imageUrl: 'https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?q=80&w=1000',
        category: 'Electronics',
        rating: 4.5,
      ),
      ProductModel(
        id: 'p6',
        title: 'Pulsar Portable Bluetooth Speaker',
        description: 'Powerful 360-degree sound in a compact design. 20 hours of playtime and IPX7 waterproof rating.',
        price: 89.99,
        imageUrl: 'https://images.unsplash.com/photo-1608333123532-d39fa2711f56?q=80&w=1000',
        category: 'Audio',
        rating: 4.4,
      ),
    ];
  }
}
