import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

const String _cardIframeScriptUrl =
    'https://iframe-dev.accelerationcloud.com/card-iframe-v2.min.js';

class CardIframeWidget extends StatefulWidget {
  const CardIframeWidget({
    required this.authenticationKey,
    required this.accountPublicKey,
    required this.origin,
    this.backgroundImageUrl,
    this.businessLogoUrl,
    this.primaryColor,
    this.primaryFontcolor,
    this.secondaryColor,
    this.secondaryFontcolor,
    this.businessName,
    super.key,
  });

  /// The single-use token returned by the Generate iFrame Token API (V2).
  final String authenticationKey;

  /// The account public key (PEM or base64) used to generate the token.
  final String accountPublicKey;

  /// The origin the card page is loaded under, e.g. `https://app.example.com`.
  ///
  /// Its host must be in the portal's iFrame > Allowed Domains list before the
  /// token is generated, otherwise the V2 iFrame rejects the page.
  final String origin;

  final String? backgroundImageUrl;

  final String? businessName;

  final String? businessLogoUrl;

  final Color? primaryColor;

  final Color? primaryFontcolor;

  final Color? secondaryColor;

  final Color? secondaryFontcolor;

  @override
  State<CardIframeWidget> createState() => _CardIframeWidgetState();
}

class _CardIframeWidgetState extends State<CardIframeWidget>
    with AutomaticKeepAliveClientMixin {
  String colorToHexNoAlpha(Color color) {
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';
  }

  String _buildIframeConfig() {
    final config = <String, String>{
      'authenticationKey': widget.authenticationKey,
      'accountPublicKey': widget.accountPublicKey,
      if (widget.backgroundImageUrl?.isNotEmpty == true)
        'backgroundImageUrl': widget.backgroundImageUrl!,
      if (widget.businessLogoUrl?.isNotEmpty == true)
        'businessLogoUrl': widget.businessLogoUrl!,
      if (widget.businessName?.isNotEmpty == true)
        'businessName': widget.businessName!,
      'primaryColor':
          colorToHexNoAlpha(widget.primaryColor ?? const Color(0xff595e63)),
      'primaryFontcolor': widget.primaryFontcolor == null
          ? '#ffffffcc'
          : colorToHexNoAlpha(widget.primaryFontcolor!),
      'secondaryColor':
          colorToHexNoAlpha(widget.secondaryColor ?? const Color(0xff323538)),
      'secondaryFontcolor': colorToHexNoAlpha(
          widget.secondaryFontcolor ?? const Color(0xffffffff)),
    };
    // Escape '<' so that a value can never close the surrounding script tag.
    return jsonEncode(config).replaceAll('<', r'\u003c');
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        double scale = constraints.maxWidth / 500;
        return SizedBox(
          height: 315 * scale,
          child: InAppWebView(
            initialData: InAppWebViewInitialData(
              // V2 validates the origin of the page that embeds the iFrame.
              baseUrl: WebUri(widget.origin),
              data: """<!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=$scale">
                    <title>Card Iframe</title>
                    <script src="$_cardIframeScriptUrl"></script>
                    <style>
                        #root {
                            width: 100%;
                        }
                    </style>
                </head>

                <body style="padding: 0; margin: 0;">
                    <div id="iframe-container" style="width: 100%; display: flex; justify-content: center;"></div>
                </body>
                <script>
                    window.onload = function () {
                        var iframe = new Card.Iframe('#iframe-container', ${_buildIframeConfig()});
                    }
                </script>

                </html>""",
            ),
            initialSettings: InAppWebViewSettings(
              supportZoom: true,
              // maximumZoomScale: scale,
              // initialScale: (scale % 100).ceil(),
              verticalScrollBarEnabled: false,
              enableViewportScale: false,
            ),
          ),
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
