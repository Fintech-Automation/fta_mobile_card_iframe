import 'package:flutter/material.dart';
import 'package:fta_mobile_card_iframe/card_iframe.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Card iFrame',
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController businessName = TextEditingController();

  TextEditingController token = TextEditingController();

  TextEditingController backgroundImageUrl = TextEditingController(
      text:
          'https://accloud-public-storage-dev1.s3.us-east-2.amazonaws.com/Logo/FinTech_Color.svg');

  TextEditingController businessLogoUrl = TextEditingController(
      text:
          'https://accloud-public-storage.s3.us-east-2.amazonaws.com/AccelerationCloud.png');

  bool templateWithBalance = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: <Widget>[
            TextField(
              controller: businessName,
              decoration: const InputDecoration(
                labelText: 'Business Name',
              ),
            ),
            TextField(
              controller: token,
              decoration: const InputDecoration(
                labelText: 'Authentication Key',
              ),
            ),
            TextField(
              controller: backgroundImageUrl,
              decoration: const InputDecoration(
                labelText: 'Background Image Url',
              ),
            ),
            TextField(
              controller: businessLogoUrl,
              decoration: const InputDecoration(
                labelText: 'Business Logo Url',
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {});
              },
              child: const Text('OK'),
            ),
            const SizedBox(
              height: 16,
            ),
            if (token.text.isNotEmpty == true)
              CardIframeWidget(
                authenticationKey: token.text,
                backgroundImageUrl: backgroundImageUrl.text,
                businessLogoUrl: businessLogoUrl.text,
                primaryColor: const Color(0xff595e63),
                primaryFontcolor: const Color(0xffFFFFFF),
                secondaryColor: const Color(0xff323538),
                secondaryFontcolor: const Color(0xffFFFFFF),
                businessName: businessName.text,
                templateWithBalance: templateWithBalance,
              )
          ],
        ),
      ),
    );
  }
}
