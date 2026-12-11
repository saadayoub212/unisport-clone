import 'package:flutter/material.dart';
import 'shoe.dart';

class Cart extends ChangeNotifier {
  // list of football boots for sale
  List<Shoe> shoeshop = [
    Shoe(
      name: 'Nike Air Zoom Mercurial Vapor 16 Elite',
      price: '279.95',
      description: 'White/Racer Blue - Professional grade football boots with enhanced touch and control',
      imagePath: 'lib/images/nikevapor16.webp',
    ),
    Shoe(
      name: 'adidas Predator Elite Fold-over Tongue',
      price: '279.95',
      description: 'Lucid Red/Footwear White/Core Black - Classic predator with modern technology',
      imagePath: 'lib/images/predatorelite.webp',
    ),
    Shoe(
      name: 'Nike Air Zoom Mercurial Superfly 10 Elite',
      price: '309.95',
      description: 'Hyper Turquoise/Black LIMITED EDITION - Premium speed boots with enhanced fit',
      imagePath: 'lib/images/superfly10.webp',
    ),
    Shoe(
      name: 'Nike Phantom GX Elite FG Ready',
      price: '259.95',
      description: 'Bright Crimson/Black/White - Advanced control and precision for midfield players',
      imagePath: 'lib/images/phantomgx.webp',
    ),
    Shoe(
      name: 'adidas F50 + FG Pure Victory',
      price: '299.95',
      description: 'Footwear White/Core Black/Solar Yellow - Speed focused boots with lightweight design',
      imagePath: 'lib/images/f50plus.webp',
    ),
    Shoe(
      name: 'Nike Tiempo Legend 10 Elite FG Pearl',
      price: '279.95',
      description: 'Sail/Dark Atomic Teal LIMITED EDITION - Premium leather boots for exceptional touch',
      imagePath: 'lib/images/tiempo10.webp',
    ),
    Shoe(
      name: 'adidas Predator Elite Laceless FG Advancement',
      price: '279.95',
      description: 'Bleu/Blanc/Rouge - Firm grass version for consistent performance',
      imagePath: 'lib/images/predatorag.webp',
    ),
    Shoe(
      name: 'Nike Air Zoom Mercurial Vapor 15 Elite FG Mad Brilliance',
      price: '259.95',
      description: 'Pink Foam/Black - Speed boots with enhanced grip and acceleration',
      imagePath: 'lib/images/vapor15.jpg',
    ),
  ];

  // Rest of the Cart class implementation remains the same
  List<Shoe> userCart = [];

  List<Shoe> getShoeList() {
    return shoeshop;
  }

  List<Shoe> getUserCart() {
    return userCart;
  }

  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }

  void clearCart() {
    userCart.clear();
    notifyListeners();
  }

  double calculateTotal() {
    double total = 0;
    for (var shoe in userCart) {
      total += double.parse(shoe.price);
    }
    return total;
  }

  int getCartLength() {
    return userCart.length;
  }

  bool isCartEmpty() {
    return userCart.isEmpty;
  }

  bool isItemInCart(Shoe shoe) {
    return userCart.contains(shoe);
  }
}
