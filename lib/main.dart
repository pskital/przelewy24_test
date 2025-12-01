import 'package:flutter/material.dart';
import 'package:p24_sdk/p24_sdk.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Przelewy 24 test', home: const MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Przelewy 24 test')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              payPrzelewy24();
            },
            child: Text('Zapłać'),
          ),
        ],
      ),
    );
  }

  Future<void> payPrzelewy24() async {
    final settings = P24Settings(
      merchantId: 0, //TODO merchantId
      crc: '', //TODO crc
      url: '', //TODO url
    );

    final params = TransactionParams(
      merchantId: settings.merchantId,
      crc: settings.crc,
      sessionId: 'uuid',
      amount: 500,
      currency: 'PLN',
      description: 'Opłata za zamówienie',
      email: 'kontakt@opono24.com',
      country: 'PL',
      address: 'ulica',
      zip: 'kod pocztowy',
      city: 'miasto',
      phone: 'telefon',
      urlStatus: settings.url,
    );

    await P24SDK.trnDirect(TrnDirectParams(transactionParams: params));
  }
}

class P24Settings {
  P24Settings({required this.merchantId, required this.crc, required this.url});

  final int merchantId;
  final String crc;
  final String url;
}
