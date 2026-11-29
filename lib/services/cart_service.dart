import 'package:shop_ease/models/cart_item.dart';
import 'package:shop_ease/models/product.dart';

class CartService {
  static final List<Product> favorites = [];
  static final List<CartItem> cartItems = [];

  static bool isFavorite(Product product) {
    return favorites.any((item) => item.id == product.id);
  }

  static void toggleFavorite(Product product) {
    final index = favorites.indexWhere((item) => item.id == product.id);
    if (index >= 0) {
      favorites.removeAt(index);
    } else {
      favorites.add(product);
    }
  }

  static void addToCart(Product product, {int quantity = 1}) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      cartItems[index].quantity += quantity;
    } else {
      cartItems.add(CartItem(product: product, quantity: quantity));
    }
  }

  static void removeFromCart(Product product) {
    cartItems.removeWhere((item) => item.product.id == product.id);
  }

  static void updateQuantity(Product product, int quantity) {
    final index = cartItems.indexWhere((item) => item.product.id == product.id);
    if (index < 0) return;
    if (quantity <= 0) {
      cartItems.removeAt(index);
    } else {
      cartItems[index].quantity = quantity;
    }
  }

  static double getTotalPrice() {
    double total = 0;
    for (final item in cartItems) {
      total += item.product.price * item.quantity;
    }
    return total;
  }

  static void clearCart() {
    cartItems.clear();
  }
}
