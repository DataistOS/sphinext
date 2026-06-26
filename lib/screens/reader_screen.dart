import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../providers/doc_provider.dart';

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({super.key});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late WebViewController _controller;
  bool _isDesktop = false;

  @override
  void initState() {
    super.initState();

    _isDesktop = Platform.isLinux || Platform.isWindows || Platform.isMacOS;

    if (!_isDesktop) {
      final doc = Provider.of<DocProvider>(context, listen: false).currentDoc;
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(Uri.parse(doc.url));
    }
  }

  Future<void> _launchInBrowser(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final doc = Provider.of<DocProvider>(context).currentDoc;

    return Scaffold(
      appBar: AppBar(title: Text(doc.name)),
      body: _isDesktop
          ? Center(
              child: ElevatedButton(
                onPressed: () => _launchInBrowser(doc.url),
                child: const Text("Open Documentation in Browser"),
              ),
            )
          : WebViewWidget(controller: _controller),
    );
  }
}
