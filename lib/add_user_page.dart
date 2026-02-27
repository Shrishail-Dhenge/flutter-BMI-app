import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'user_model.dart';

class AddUserPage extends StatefulWidget {
  @override
  _AddUserPageState createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();

  String? resultMessage;
  Color? backgroundColor;

  String calculateBMI(double weight, double heightCm) {
    double height = heightCm / 100; // convert cm to meters
    double bmi = weight / (height * height);

    if (bmi < 18.5) {
      backgroundColor = Colors.yellow;
      return "Underweight";
    } else if (bmi < 24.9) {
      backgroundColor = Colors.green;
      return "Healthy";
    } else {
      backgroundColor = Colors.red;
      return "Overweight";
    }
  }

  Future<void> handleSubmit() async {
    if (nameController.text.isEmpty ||
        weightController.text.isEmpty ||
        heightController.text.isEmpty) {
      setState(() {
        resultMessage = "Please fill all fields";
        backgroundColor = Colors.grey;
      });
      return;
    }

    double weight = double.tryParse(weightController.text) ?? 0;
    double heightCm = double.tryParse(heightController.text) ?? 0;

    if (weight <= 0 || heightCm <= 0) {
      setState(() {
        resultMessage = "Invalid weight or height";
        backgroundColor = Colors.grey;
      });
      return;
    }

    String result = calculateBMI(weight, heightCm);

    UserModel user = UserModel(
      name: nameController.text,
      weight: weight,
      height: heightCm,
      result: result,
    );
    await DBHelper().insertUser(user);

    setState(() {
      resultMessage = "Result = $result";
    });

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context, true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add User")),
      body: Container(
        color: backgroundColor ?? Colors.white,
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Name field: only characters
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
                keyboardType: TextInputType.name,
              ),
              // Weight field: only numbers
              TextFormField(
                controller: weightController,
                decoration: const InputDecoration(labelText: "Weight (kg)"),
                keyboardType: TextInputType.number,
              ),
              // Height field: only numbers
              TextFormField(
                controller: heightController,
                decoration: const InputDecoration(labelText: "Height (cm)"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text("Submit"),
                onPressed: handleSubmit,
              ),
              const SizedBox(height: 20),
              if (resultMessage != null)
                Text(
                  resultMessage!,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
            ],
          ),
        ),
      ),
    );
  }
}