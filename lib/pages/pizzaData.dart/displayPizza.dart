import 'package:flutter/material.dart';
import 'package:pizza_store/pages/pizzaData.dart/pizzaList.dart';

class PizzaListWidget extends StatefulWidget {
  @override
  _PizzaListWidgetState createState() => _PizzaListWidgetState();
}

class _PizzaListWidgetState extends State<PizzaListWidget> {
  late Future<List<dynamic>> _pizzaData;

  @override
  void initState() {
    super.initState();
    _pizzaData = fetchPizzaData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text('Pizza List')),
      body: FutureBuilder<List<dynamic>>(
        future: _pizzaData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No pizza data found.'));
          } else {
            final pizzas = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, 
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemCount: pizzas.length,
                itemBuilder: (context, index) {
                  final pizza = pizzas[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.yellow, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            pizza['img'] ?? '',
                            height: 120,
                            width: 120,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Icon(Icons.local_pizza, color: Colors.white),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          pizza['name'] ?? 'Unnamed Pizza',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${pizza['price'].toString()} \$',
                          style: TextStyle(color: Colors.yellow),
                        ),
                        Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Icon(Icons.shopping_cart, color: Colors.white),
                            Icon(Icons.favorite_border, color: Colors.red),
                          ],
                        ),
                        SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              ),
            );
          }
        },
      ),
    );
  }
}
