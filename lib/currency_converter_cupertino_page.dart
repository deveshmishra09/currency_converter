import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() => _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState extends State<CurrencyConverterCupertinoPage> {

  double result = 0;
  final TextEditingController textEditingController = TextEditingController();
  
  void convert (){
    result = double.parse(textEditingController.text) * 96.34;
    setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: const Color.fromARGB(255, 7, 7, 7),
        middle : const Text('Currency converter',
          style: TextStyle(
            color:  CupertinoColors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        // actions: [Text('EXIT')],
      ),
      backgroundColor: const Color.fromARGB(255, 13, 13, 13),
      child: Padding(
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
              
              // padding
              // container
              CupertinoTextField(
                controller: textEditingController,
                style: const TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                  fontSize: 25,
                ),
                decoration: BoxDecoration(
                color: const Color.fromARGB(255, 243, 2, 2),
                  border: Border.all(
                    color: const Color.fromARGB(255, 243, 2, 2),
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(17),
                ),
                placeholder: 'Enter amount in USD',
                prefix: Icon(CupertinoIcons.money_dollar,
                    color: Color.fromARGB(255, 255, 255, 255),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),

              const SizedBox(height: 10), // SizeBox is used for padding

              //Button
              CupertinoButton(
                onPressed: convert, // convert is a function
                color: const Color.fromARGB(255, 243, 2, 2),
                child: const Text('convert'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}