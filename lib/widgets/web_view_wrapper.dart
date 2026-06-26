// lib/widgets/web_view_wrapper.dart
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart'; // برای اندروید/iOS
// import 'package:webview_cef/webview_cef.dart'; // اگر در لینوکس هستی این را اضافه کن

Widget getPlatformWebView(String url) {
  if (Platform.isLinux) {
    // اینجا باید کدهای مربوط به webview_cef را بنویسی
    return const Center(child: Text("WebView for Linux is not fully implemented yet"));
  } else {
    // کد فعلی برای اندروید و iOS
    return WebViewWidget(controller: /* controller here */);
  }
}