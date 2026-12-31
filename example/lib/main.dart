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
  bool show = false;

  TextEditingController businessName = TextEditingController();

  TextEditingController token = TextEditingController();

  TextEditingController accountPublicKey = TextEditingController();

  TextEditingController origin = TextEditingController();

  TextEditingController backgroundImageUrl = TextEditingController(
      text:
          'https://accloud-public-storage-dev1.s3.us-east-2.amazonaws.com/Logo/FinTech_Color.svg');

  TextEditingController businessLogoUrl = TextEditingController(
      text:
          'https://accloud-public-storage.s3.us-east-2.amazonaws.com/AccelerationCloud.png');

  TextEditingController primaryColor = TextEditingController();

  TextEditingController primaryFontcolor = TextEditingController();

  TextEditingController secondaryColor = TextEditingController();

  TextEditingController secondaryFontcolor = TextEditingController();

  Color? colorWithHexString(String hexString) {
    if (hexString.length == 6) {
      return Color(int.parse('0xff$hexString'));
    } else if (hexString.length == 8) {
      return Color(int.parse('0x$hexString'));
    } else {
      return null;
    }
  }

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
                labelText: 'Authentication Key *',
              ),
            ),
            TextField(
              controller: accountPublicKey,
              // Multiline keeps the line breaks of a pasted PEM key.
              minLines: 1,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Account Public Key *',
              ),
            ),
            TextField(
              controller: origin,
              decoration: const InputDecoration(
                labelText: 'Origin *',
                hintText: 'https://app.yourbusiness.com',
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
            TextField(
              controller: primaryColor,
              decoration: const InputDecoration(
                labelText: 'Primary Color',
              ),
            ),
            TextField(
              controller: primaryFontcolor,
              decoration: const InputDecoration(
                labelText: 'Primary Fontcolor',
              ),
            ),
            TextField(
              controller: secondaryColor,
              decoration: const InputDecoration(
                labelText: 'Secondary Color',
              ),
            ),
            TextField(
              controller: secondaryFontcolor,
              decoration: const InputDecoration(
                labelText: 'Secondary Font Color',
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  show = !show;
                });
              },
              child: const Text('OK'),
            ),
            const SizedBox(
              height: 16,
            ),
            if (show &&
                token.text.trim().isNotEmpty &&
                accountPublicKey.text.trim().isNotEmpty &&
                origin.text.trim().isNotEmpty)
              CardIframeWidget(
                authenticationKey: token.text.trim(),
                accountPublicKey: accountPublicKey.text.trim(),
                origin: origin.text.trim(),
                backgroundImageUrl: backgroundImageUrl.text,
                businessLogoUrl: businessLogoUrl.text,
                primaryColor: colorWithHexString(primaryColor.text),
                primaryFontcolor: colorWithHexString(primaryFontcolor.text),
                secondaryColor: colorWithHexString(secondaryColor.text),
                secondaryFontcolor: colorWithHexString(secondaryFontcolor.text),
                businessName: businessName.text,
              ),
          ],
        ),
      ),
    );
  }
}
