import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/purchase_history.dart';
import 'package:intl/intl.dart' show DateFormat;

class PurchaseHistoryPage extends StatelessWidget {
  const PurchaseHistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<PurchaseHistory>(
      builder: (context, purchaseHistory, child) {
        return Scaffold(
          backgroundColor: Colors.grey[100],
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50),
                const Text(
                  'Purchase History',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Color.fromARGB(255, 0, 0, 0)
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: purchaseHistory.purchaseHistory.isEmpty
                      ? const Center(
                          child: Text(
                            'No purchase history yet',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : ListView.builder(
                          itemCount: purchaseHistory.purchaseHistory.length,
                          itemBuilder: (context, index) {
                            final purchase = purchaseHistory.purchaseHistory[index];
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: ListTile(
                                leading: Image.asset(
                                  purchase.imageUrl,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                                title: Text(
                                  purchase.productName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  'Purchased on: ${DateFormat('MMM dd, yyyy').format(purchase.purchaseDate)}\n'
                                  'Price: \$${purchase.price.toStringAsFixed(2)}',
                                ),
                                isThreeLine: true,
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
