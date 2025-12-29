import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DesiDimePage extends StatefulWidget {
  const DesiDimePage({super.key});

  @override
  State<DesiDimePage> createState() => _UrlInContainerState();
}

class _UrlInContainerState extends State<DesiDimePage> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..loadRequest(
            Uri.parse('https://staging.desidime.com/santa2025/login'),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar: AppBar(title: const Text("URL inside Container"),backgroundColor: Colors.black,),
      body: Column(
        children: [
          Expanded(
            child: Container(
              // height: MediaQuery.of(context).size.height,
              // width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(0)),
              clipBehavior: Clip.hardEdge,
              child: WebViewWidget(controller: controller),
            ),
          ),
        ],
      ),
    );
  }
}
