import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const MyHomePage(title: 'Tip Calculator'),
      );
    }
  }

  class MyHomePage extends StatefulWidget {
    const MyHomePage({super.key, required this.title});

    final String title;

    @override
    State<MyHomePage> createState() => _MyHomePageState();
  }

  class _MyHomePageState extends State<MyHomePage> {
    
    final totalBillAmount = TextEditingController();
    double calculatedTip = 0.0;
    bool isGreatService = false;

    
      @override
      Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text("Tip Calculator"),
                const Text("Bill amount"),
                TextField(
                controller:totalBillAmount,
                ),
                Row(mainAxisSize: MainAxisSize.min,
                children: [
                  Switch(value: isGreatService, 
                  onChanged: (value) {
                  setState(() {
                    isGreatService = value;
                  });
                  }
                  ),
                  const Text('Great service?'),
                ],
                ),
                Text("Tip: \$${calculatedTip.toStringAsFixed(2)}"),
                ElevatedButton(
                  onPressed: () {
                    if (totalBillAmount.text.isNotEmpty) {
                      setState(() {
                          calculatedTip = double.parse(totalBillAmount.text)
                           * (isGreatService ? 0.2 : 0.15);
                      });
                    }
                  },
                  child: const Text('Calculate')
                )
              ]
            ),
          )
        ),
     
      );
      }
  }
   