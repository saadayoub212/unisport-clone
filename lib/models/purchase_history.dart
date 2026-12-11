import 'package:flutter/foundation.dart';

class PurchaseItem {
  final String productName;
  final double price;
  final DateTime purchaseDate;
  final String imageUrl;

  PurchaseItem({
    required this.productName,
    required this.price,
    required this.purchaseDate,
    required this.imageUrl,
  });
}

class PurchaseHistory with ChangeNotifier {
  final List<PurchaseItem> _purchaseHistory = [];

  List<PurchaseItem> get purchaseHistory => _purchaseHistory;

  void addPurchase(PurchaseItem purchase) {
    _purchaseHistory.add(purchase);
    notifyListeners();
  }

  void clearHistory() {
    _purchaseHistory.clear();
    notifyListeners();
  }
}
