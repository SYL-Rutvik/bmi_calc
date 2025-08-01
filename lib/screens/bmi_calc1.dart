import 'package:bmi_calc/screens/result_screen.dart';
import 'package:flutter/material.dart';

class BmiCalcScreen extends StatefulWidget {
  const BmiCalcScreen({super.key});

  @override
  State<BmiCalcScreen> createState() => _BmiCalcScreenState();
}

class _BmiCalcScreenState extends State<BmiCalcScreen> {
  double result = 0;
  TextEditingController wtTxtController = TextEditingController();
  TextEditingController htTxtController = TextEditingController();
  bool isValid = false;
  void validate() {
    if (wtTxtController.text.isNotEmpty && htTxtController.text.isNotEmpty) {
      isValid = true;
    } else {
      isValid = false;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI Calc')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                validate();
              },
              controller: wtTxtController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Weight in kgs",
                hintText: "Enter your weight in kgs",
              ),
            ),
            SizedBox(height: 10),
            TextField(
              onChanged: (value) {
                validate();
              },
              controller: htTxtController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Height in meters",
                hintText: "Enter your height in meters",
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: !isValid
                  ? null
                  : () {
                      double wt = double.parse(wtTxtController.text);
                      double ht = double.parse(htTxtController.text);
                      result = wt / (ht * ht);
                      setState(() {});
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(result),
                        ),
                      );
                    },
              child: Text('Calculate'),
            ),
            SizedBox(height: 20),
            // Text(
            //   'Result: ${result.toStringAsFixed(2)}',
            //   style: TextStyle(fontSize: 30),
            // ),
            // SizedBox(height: 20),
            // ResultScreen(result),
          ],
        ),
      ),
    );
  }
}
