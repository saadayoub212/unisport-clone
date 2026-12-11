  import 'package:flutter/material.dart';
  import 'package:nike/components/clothing_tile.dart';
  import 'package:nike/models/cart.dart';
  import 'package:nike/models/shoe.dart';
  import 'package:provider/provider.dart';

  class ShopPage extends StatefulWidget {
    const ShopPage({super.key});

    @override
    State<ShopPage> createState() => _ShopPageState();
  }

  class _ShopPageState extends State<ShopPage> {
    void addShoeToCart(Shoe shoe) {
      Provider.of<Cart>(context, listen: false).addItemToCart(shoe);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Successfully Added!'),
          content: Text('Check your Cart'),
        ),
      );
    }

    @override
    Widget build(BuildContext context) {
      return Consumer<Cart>(
        builder: (context, value, child) => Column(
          children: [
            // Search bar
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.symmetric(horizontal: 25),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 189, 182, 182),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Search for boots...'),
                  Icon(
                    Icons.search,
                    color: Color.fromARGB(255, 255, 255, 255),
                  )
                ],
              ),
            ),

            // Welcome message
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 25.0),
              child: Text(
                'Find Your Perfect Football Boots',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),

            // Featured section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'Featured Boots ⚽',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Horizontal list of football boots
            Expanded(
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: value.getShoeList().length,
      physics: const PageScrollPhysics(), // Makes scrolling snap to pages
      itemBuilder: (context, index) {
        Shoe shoe = value.getShoeList()[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: ShoeTile(
            shoe: shoe,
            onTap: () => addShoeToCart(shoe),
          ),
        );
      },
    ),
  ),
            Padding(
              padding: const EdgeInsets.only(
                top: 25.0,
                left: 25,
                right: 25,
              ),
              child: Divider(
                color: Colors.grey[300],
              ),
            ),
          ],
        ),
      );
    }
  }
