import 'package:flutter/material.dart';
import '../models/doc_source.dart';
import '../core/constants/doc_list.dart';

class DocProvider with ChangeNotifier {
  DocSource _currentDoc = docSources.first;

  DocSource get currentDoc => _currentDoc;

  void setDoc(DocSource doc) {
    _currentDoc = doc;
    notifyListeners();
  }
}
