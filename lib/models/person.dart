import 'package:cloud_firestore/cloud_firestore.dart';

class Person {
  String? id;
  String? name;
  int? age;
  DateTime? dataNascimento;

  Person({
    this.id,
    required this.name,
    required this.age,
    required this.dataNascimento,
  });

  factory Person.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> docu) {
    final data = docu.data()!;
    return Person(
      id: docu.id,
      name: data['name'] ?? '',
      age: data['age'] ?? 0,
      dataNascimento: (data['date'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'date': Timestamp.fromDate(dataNascimento!),
    };
  }
}
