import 'package:flutter/material.dart';

  // 1. Create a variable that stores the converted currency value
  // 2. Create a function that multiplies the value given by the textfield with 96.34
  // 3. Store the value in the variable that we created
  // 4. Display the value in the text widget that is displaying 0

class CurrencyConverterMaterialPage extends StatefulWidget{
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPageState();
  }

class _CurrencyConverterMaterialPageState extends State<CurrencyConverterMaterialPage> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  void convert (){ // this is a function that multiplies the value given by the textfield with 96.34
    result = double.parse(textEditingController.text) * 95.24;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final border = UnderlineInputBorder( // this is a function that creates a border for the textfield
      borderSide: const BorderSide(
        width: 2.0,
        style: BorderStyle.solid,     
      ),
      borderRadius: BorderRadius.circular(17),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 7, 7, 7),
        elevation: 0,
        title: Text('Currency Converter',
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 253, 253),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        // actions: [Text('EXIT')],
      ),
      backgroundColor: const Color.fromARGB(255, 13, 13, 13),
      body : Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                // Display the converted currency value
                'INR ${result != 0 ? result.toStringAsFixed(2) : result.toStringAsFixed(0)}', // this is a function that formats the value to 2 decimal places
                style: const TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 249, 245, 245),
                )
              ),
              
              const SizedBox(height: 20),
               // SizeBox is used for padding
              // padding
              // container
              TextField(
                controller: textEditingController,
                style: const TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                  fontSize: 25,
                ),
                decoration: InputDecoration(
                  hintText: 'Enter amount in USD',
                  hintStyle: const TextStyle(
                    color: Color.fromARGB(228, 255, 255, 255),
                    fontSize: 25,
                  ),
                  prefixIcon: const Icon(Icons.monetization_on_outlined,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                  prefixIconColor: Colors.white60,
                  filled: true,
                  fillColor: const Color.fromARGB(255, 243, 2, 2),
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),

              const SizedBox(height: 10), // SizeBox is used for padding

              //Button
              ElevatedButton(
                onPressed: convert, // convert is a function
              
                style: TextButton.styleFrom(
                  backgroundColor: 
                    const Color.fromARGB(255, 243, 2, 2,),
                  foregroundColor: 
                    const Color.fromARGB(255, 255, 255, 255),
                  minimumSize:
                    Size(double.infinity, 50),  
                  textStyle: 
                    const TextStyle(fontSize: 20),
                  shape: RoundedRectangleBorder
                    (borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('convert'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}