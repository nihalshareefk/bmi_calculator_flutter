import 'package:flutter/material.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

class _BmiState extends State<Bmi> {
TextEditingController heightcontroller=TextEditingController();
TextEditingController weightcontroller=TextEditingController();
String result="";
void calculatebmi(){
double height=double.parse(heightcontroller.text)/100;
double weight=double.parse(weightcontroller.text);
double bmi=weight/(height*height);
setState(() {
  result="your BMI is ${bmi.toStringAsFixed(2)}";
});
}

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
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "BMI CALCULATOR",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              SizedBox(height: 0),
              SizedBox(
                height:300,
                width: 400,
                child: Center(
                  child: Card(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          TextField(controller: heightcontroller,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.height),
                              labelText: "ENTER HEIGHT IN CM",
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                                          
                                          
                                          
                                          
                                          
                                          
                                          
                                          
                          TextField(controller: weightcontroller,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.line_weight),
                              labelText: "ENTER WEIGHT IN KG"
                            ),
                          ),
                          SizedBox(height: 30),
                          GestureDetector(onTap: calculatebmi,
                            child: Container(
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
                          ),Text(result)
                        ],                    ),
                    ),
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
