import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:lab_03/single_contact_list.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Contact List'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _permissionDenied = false;
  List<Contact>? _contacts;

  Future _fetchContacts() async {
    final status = await FlutterContacts.permissions.request(
        PermissionType.readWrite
    );
    if (status != PermissionStatus.granted &&
        status != PermissionStatus.limited) {
      setState(() {
        _permissionDenied = true;
      });
    } else {
      final contacts = await FlutterContacts.getAll(
        properties: {
          ContactProperty.name,
          ContactProperty.photoThumbnail,
          ContactProperty.photoFullRes,
          ContactProperty.phone,
        }
      );
      setState(() {
        _contacts = contacts;
      });
    }
  }

  @override
  void initState(){
    super.initState();
    _fetchContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _permissionDenied
          ? const Center(
        child: Text(
          "Permission denied",
          style: TextStyle(
            fontSize: 28.0,
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      )
          : _contacts == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: _contacts?.length ?? 0,
        itemBuilder: (context, index) {
          final contact = _contacts![index];
          Uint8List? photo =
              contact.photo?.thumbnail ?? contact.photo?.fullSize;
          String number = contact.phones.isNotEmpty
              ? contact.phones.first.number
              : '--';
          return SingleContactInList(
            contact.displayName ?? 'No Name',
            photo == null
                ? const CircleAvatar(child: Icon(Icons.person))
                : CircleAvatar(backgroundImage: MemoryImage(photo)),
            number,
          );
        },
      ),
    );
  }
}