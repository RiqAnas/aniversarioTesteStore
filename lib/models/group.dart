import 'package:cloud_firestore/cloud_firestore.dart';

class Group {
  String? id;
  String name;

  Group({this.id, required this.name});

  factory Group.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> docu) {
    final data = docu.data()!;
    return Group(id: docu.id, name: data['name'] ?? '');
  }
}
