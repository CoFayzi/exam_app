import 'package:flutter/material.dart';

class SafetyScreen extends StatelessWidget {
  const SafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Safety, \n instructions",style: TextStyle(fontSize: 22),)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            "Safety Instructions All information and instructions in the present Safety Instruction set have been compiled in consideration of current standards and guidelines, the state of technology and our many years of experience and knowledge.\n\n"
            "Operating Instruction & Manual are separate documents to be found on company website for each product, equipment, and devices. "
            "The Operating Instructions provide you with all the information necessary to install and operate the products, equipment, and devices.\n\n"
            "The present Safety Instructions informs the operator how to:\n\n"
            "- operate the device according to safety requirements,\n"
            "- maintain the device according to guidelines,\n"
            "- clean the device according to guidelines,\n"
            "- take appropriate measures should a fault occur.\n\n"
            "The operator and laboratory responsible is urged to...",
            style: TextStyle(fontSize: 20, height: 1.5),
          ),
        ),
      ),
    );
  }
}