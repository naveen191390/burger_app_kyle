import 'package:flutter/material.dart';

class Dashbordpage extends StatefulWidget {
  const Dashbordpage({super.key});

  @override
  State<Dashbordpage> createState() => _DashbordpageState();
}

class _DashbordpageState extends State<Dashbordpage> {
  List<Map<String, dynamic>> items = [
    {"name": "Hotdog Burger", "price": "AED 7.00", "img": "images/burg1.jpg"},
    {
      "name": "Jumbo Prawns Burger",
      "price": "AED 10.00",
      "img": "images/burg2.jpg",
    },
    {"name": "Chicken Burger", "price": "AED 8.00", "img": "images/burg3.jpg"},
    {
      "name": "Chicken Burger",
      "price": "AED 8.00",
      "img": "images/burg3.1.jpg",
    },
    {"name": "Cheese Burger", "price": "AED 9.00", "img": "images/burg4.jpg"},
    {
      "name": "Jumbo Prawns Burger",
      "price": "AED 10.00",
      "img": "images/burg5.jpg",
    },
    {
      "name": "Jumbo Prawns Burger",
      "price": "AED 10.00",
      "img": "images/burg6.jpeg",
    },
    {
      "name": "Jumbo Prawns Burger",
      "price": "AED 10.00",
      "img": "images/burg7.jpg",
    },
    {
      "name": "Jumbo Prawns Burger",
      "price": "AED 10.00",
      "img": "images/burg8.jpg",
    },
    {
      "name": "Jumbo Prawns Burger",
      "price": "AED 10.00",
      "img": "images/burg9.1.jpg",
    },
  ];

  Map<int, int> cart = {};

  void showProductCard(Map<String, dynamic> item, int index) {
    int quantity = 1;
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Container(
                width: 350,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(item["img"], height: 120),
                    const SizedBox(height: 15),
                    Text(
                      item["name"],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item["price"],
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            if (quantity > 1) {
                              setStateDialog(() {
                                quantity--;
                              });
                            }
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text(
                          "$quantity",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setStateDialog(() {
                              quantity++;
                            });
                          },
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          if (cart.containsKey(index)) {
                            cart[index] = cart[index]! + quantity;
                          } else {
                            cart[index] = quantity;
                          }
                        });
                        Navigator.pop(context);
                      },
                      child: const Text("Add to Cart"),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Close"),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void saveOrder() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Success"),
          content: const Text("Order saved successfully!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Pay Later"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
    setState(() {
      cart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: "Search menu items...",
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search),
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: GridView.builder(
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                return GestureDetector(
                  onTap: () {
                    showProductCard(item, index);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(blurRadius: 5, color: Colors.black12),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Image.asset(
                              item["img"],
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            item["name"],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            item["price"],
                            style: const TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          if (cart.isNotEmpty)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 80,
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(blurRadius: 5, color: Colors.black12),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${cart.length} item(s) in cart",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: saveOrder,
                      child: const Text("Save Order"),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
