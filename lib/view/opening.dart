import 'package:burer_app_kyle/main.dart';
import 'package:burer_app_kyle/view/experiance.dart';
import 'package:burer_app_kyle/view/home.dart';
import 'package:flutter/material.dart';

class Openingpage extends StatefulWidget {
  const Openingpage({super.key});

  @override
  State<Openingpage> createState() => OpeningpageState();
}

class OpeningpageState extends State<Openingpage> {
  final TextEditingController periodController = TextEditingController();
  final TextEditingController postingController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  String paymentMode = "-- Select --";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Dashbordpage()),
                );
              },
              icon: const Icon(Icons.home_outlined),
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Experiances()),
                );
              },
              icon: const Icon(Icons.local_shipping_outlined),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.weekend_outlined),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.restaurant_menu_outlined),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.logout_outlined)),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  "Create Opening Entry",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: periodController,
                      decoration: const InputDecoration(
                        labelText: "Period Start Date",
                        hintText: "dd-mm-yyyy",
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: TextField(
                      controller: postingController,
                      decoration: const InputDecoration(
                        labelText: "Posting Date",
                        border: OutlineInputBorder(),
                        suffixIcon: Icon(Icons.calendar_today),
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  const Expanded(
                    child: TextField(
                      enabled: false,
                      decoration: InputDecoration(
                        labelText: "Company",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const TextField(
                enabled: false,
                decoration: InputDecoration(
                  labelText: "User",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(12),
                color: Colors.grey.shade300,
                child: const Row(
                  children: [
                    Expanded(child: Text("Mode of Payment")),
                    Expanded(child: Text("Opening Amount")),
                    SizedBox(width: 60, child: Text("Action")),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(10),
                color: Colors.white,
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField(
                        value: paymentMode,
                        items: const [
                          DropdownMenuItem(
                            value: "-- Select --",
                            child: Text("-- Select --"),
                          ),
                          DropdownMenuItem(value: "Cash", child: Text("Cash")),
                          DropdownMenuItem(value: "Card", child: Text("Card")),
                        ],
                        onChanged: (value) {
                          setState(() {
                            paymentMode = value!;
                          });
                        },
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: TextField(
                        controller: amountController,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.close, color: Colors.red),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 40,
                width: 350,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Openingpage()),
                  ),
                  child: const Text(
                    "Add payment method",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(15),
                color: Colors.grey.shade300,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("Total Opening Amount:"), Text("AED 0.00")],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {},
                    child: const Text("Submit Opening Entry"),
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    onPressed: () {},
                    child: const Text("Cancel"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
