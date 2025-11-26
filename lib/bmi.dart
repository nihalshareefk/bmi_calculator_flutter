import 'package:flutter/material.dart';

class Bmi extends StatelessWidget {
  const Bmi({super.key});

  @override
  Widget build(BuildContext context) {
    // ignore: dead_code
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 75, 3, 85),
              const Color.fromARGB(255, 181, 18, 196),
            ],
          ),
        ),
        child: Center(
          child: Column(
            children: [
              Text(
                "BMI CALCULATOR",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              SizedBox(height: 30),
              SizedBox(
                height: 500,
                width: 500,
                child: Card(
                  color: Colors.white,
                  child: Column(
                    children: [
                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.height),
                          labelText: "ENTER HEIGHT IN CM",
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6),borderSide: 
                          )
                        ),
                      ),








                      TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.line_weight),
                          labelText: "ENTER WEIGHT IN KG"
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        height: 30,
                        width: 200,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.purple, Colors.purpleAccent],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "CALCULATE",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ],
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
