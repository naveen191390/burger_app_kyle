import 'package:burer_app_kyle/view/opening.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  Loginpage({super.key});

  @override
  State<Loginpage> createState() => LoginpageState();
}

class LoginpageState extends State<Loginpage> {
  bool ischeck = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade400,
      body: Center(
        child: Container(
          width: 370,
          padding: EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Login",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 25),

              Align(
                alignment: Alignment.centerLeft,
                child: Text("Mobile Number or Username:"),
              ),

              SizedBox(height: 5),

              TextField(
                decoration: InputDecoration(
                  hintText: "Enter identifier",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              Align(alignment: Alignment.centerLeft, child: Text("Password:")),

              SizedBox(height: 5),

              TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Enter password",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 20),

              Row(
                children: [
                  Checkbox(
                    value: ischeck,
                    onChanged: (ValueKey) {
                      setState(() {
                        ischeck = ValueKey!;
                      });
                    },
                  ),
                  Text("Login to Admin Panel"),
                ],
              ),

              SizedBox(height: 20),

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
                    "Login",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
