import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () => _saveInSecureStorage(),
                child: Text('Save in Secure Storage'),
              ),
              ElevatedButton(
                onPressed: () => _viewFromSecureStorage(),
                child: Text('View from Secure Storage'),
              ),
              Divider(),
              ElevatedButton(
                onPressed: () => _saveInInternalStorage(),
                child: Text('Save in Internal Storage'),
              ),
              ElevatedButton(
                onPressed: () => _viewFromInternalStorage(),
                child: Text('View from Internal Storage'),
              ),
              Divider(),
              ElevatedButton(
                onPressed: () => _saveInExternalStorage(),
                child: Text('Save in External Storage'),
              ),
              ElevatedButton(
                onPressed: () => _viewFromExternalStorage(),
                child: Text('View from External Storage'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveInSecureStorage() async {
    FlutterSecureStorage storage = FlutterSecureStorage();
    await storage.write(key: 'API_KEY', value: '1234');
    debugPrint('Saved in secure storage');
  }

  void _viewFromSecureStorage() async {
    FlutterSecureStorage storage = FlutterSecureStorage();
    String apiKey = await storage.read(key: 'API_KEY') ?? '';
    debugPrint('API Key: $apiKey');
  }

  Future<void> _saveInInternalStorage() async {
    Directory directory = await getApplicationSupportDirectory();
    String path = join(directory.path, 'my_file.txt');
    File file = File(path);
    file.writeAsString('Hello Flutter geeks');
    debugPrint('Saved in internal storage');
  }

  Future<void> _viewFromInternalStorage() async {
    Directory directory = await getApplicationSupportDirectory();
    String path = join(directory.path, 'my_file.txt');
    File file = File(path);
    if (file.existsSync()) {
      String content = await file.readAsString();
      print('Content: $content');
    }
  }

  Future<void> _saveInExternalStorage() async {
    Directory? directory = await getExternalStorageDirectory();
    if (directory != null) {
      print('Directory path: ${directory.path}');
      String path = join(directory.path, 'my_ext_file.txt');
      File file = File(path);
      file.writeAsString('Hello Flutter geeks');
      debugPrint('Saved in external storage');
    }
  }

  void _viewFromExternalStorage() async {
    Directory? directory = await getExternalStorageDirectory();
    if (directory != null) {
      String path = join(directory.path, 'my_ext_file.txt');
      File file = File(path);
      if (file.existsSync()) {
        String content = file.readAsStringSync();
        debugPrint('Content: $content');
      }
    }
  }
}
