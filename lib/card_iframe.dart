import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

class CardIframeWidget extends StatefulWidget {
  const CardIframeWidget({
    required this.authenticationKey,
    this.templateWithBalance = false,
    this.backgroundImageUrl,
    this.businessLogoUrl,
    this.primaryColor,
    this.primaryFontcolor,
    this.secondaryColor,
    this.secondaryFontcolor,
    this.businessName,
    super.key,
  });

  final String authenticationKey;

  final bool templateWithBalance;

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
    print(color);
    return '#${color.value.toRadixString(16).padLeft(8, '0').substring(2)}';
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
              data: """<!DOCTYPE html>
                <html lang="en">

                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=$scale">
                    <title>Card Iframe</title>
                    <script src="https://iframe.accelerationcloud.com/card-iframe.min.js"></script>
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
                        var iframe = new Card.Iframe('#iframe-container',
                            {
                                authenticationKey: '${widget.authenticationKey}',
                                templateWithBalance: ${widget.templateWithBalance == true ? 'true' : 'false'},
                                ${widget.backgroundImageUrl?.isNotEmpty == true ? 'backgroundImageUrl: "${widget.backgroundImageUrl}",' : ''}
                                ${widget.businessLogoUrl?.isNotEmpty == true ? 'businessLogoUrl: "${widget.businessLogoUrl}",' : ''}
                                ${widget.businessName?.isNotEmpty == true ? 'businessName: "${widget.businessName}",' : ''}
                                primaryColor: '${colorToHexNoAlpha(widget.primaryColor ?? const Color(0xff595e63))}',
                                primaryFontcolor: '${colorToHexNoAlpha(widget.primaryFontcolor ?? const Color(0xffffffcc))}',
                                secondaryColor: '${colorToHexNoAlpha(widget.secondaryColor ?? const Color(0xff323538))}',
                                secondaryFontcolor: '${colorToHexNoAlpha(widget.secondaryFontcolor ?? const Color(0xffffffff))}',
                            }
                        );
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
