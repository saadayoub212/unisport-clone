import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:nike/models/cart.dart';
import 'package:nike/models/shoe.dart';
import 'package:nike/models/purchase_history.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void pay(BuildContext context, Cart cart) {
    final purchaseHistory = Provider.of<PurchaseHistory>(context, listen: false);

    // Add items to purchase history
    for (var shoe in cart.getUserCart()) {
      purchaseHistory.addPurchase(
        PurchaseItem(
          productName: shoe.name,
          price: double.parse(shoe.price),
          purchaseDate: DateTime.now(),
          imageUrl: shoe.imagePath,
        ),
      );
    }

    // Clear the cart
    cart.clearCart();

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Purchase successful! Check your Purchase History'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(
      builder: (context, cart, child) => Scaffold(
        backgroundColor: Colors.grey[100],
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),

              // Cart Header
              const Text(
                'My Cart',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color.fromARGB(255, 0, 0, 0)
                ),
              ),
              const SizedBox(height: 20),

              // Cart Items List
              Expanded(
                child: cart.getUserCart().isEmpty
                    ? const Center(
                        child: Text(
                          'Your cart is empty',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: cart.getUserCart().length,
                        itemBuilder: (context, index) {
                          Shoe individualShoe = cart.getUserCart()[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: ListTile(
                                leading: Image.asset(
                                  individualShoe.imagePath,
                                  height: 60,
                                ),
                                title: Text(
                                  individualShoe.name,
                                  style: const TextStyle(fontWeight: FontWeight.bold,color: Color.fromARGB(255, 48, 45, 45)),
                                ),
                                subtitle: Text('\$${individualShoe.price}'),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    cart.removeItemFromCart(individualShoe);
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),

              // Payment Button
              if (cart.getUserCart().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // Total Price
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total:',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 59, 59, 59)
                              ),
                            ),
                            Text(
                              '\$${cart.calculateTotal()}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 54, 54, 54)
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Pay Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => pay(context, cart),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 0, 228, 57),
                            padding: const EdgeInsets.all(16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Pay Now',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
