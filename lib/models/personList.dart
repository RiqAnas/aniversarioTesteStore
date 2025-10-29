import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:testestore/models/person.dart';

class Personlist extends ChangeNotifier {
  final _db = FirebaseFirestore.instance.collection("pessoas");
  List<Person> _listinha = [];

  List<Person> get items => [..._listinha];

  bool dateChecker(DateTime date) {
    DateTime aniversarioData = DateTime(date.day, date.month);

    DateTime dataAtual = DateTime(DateTime.now().day, DateTime.now().month);

    return aniversarioData.isAtSameMomentAs(dataAtual);
  }

  bool dateComparer(DateTime date) {
    DateTime aniversarioData = DateTime(date.day, date.month);

    DateTime dataAtual = DateTime(DateTime.now().day, DateTime.now().month);

    return aniversarioData.isAfter(dataAtual);
  }

  Future<void> addPerson(Person pessoa) async {
    try {
      final persona = <String, dynamic>{
        "name": pessoa.name,
        "age": pessoa.age,
        "date": Timestamp.fromDate(pessoa.dataNascimento!),
      };

      await _db.add(persona).then((docu) => pessoa.id = docu.id);
      _listinha.add(pessoa);
    } catch (erro) {
      print("EEEEEEEEEEEEEEEEEEEEEERRRRRRRRRRROOOOOOOOOOOOOOOOOOOOOO");
    }
    notifyListeners();
  }

  Future<void> loadPerson() async {
    _listinha.clear();
    try {
      final query = await _db.get();
      final listlist = query.docs
          .map((pes) => Person.fromSnapshot(pes))
          .toList();
      listlist.forEach((pes) => _listinha.add(pes));
    } catch (e) {
      print("EEEEEEEEEEEEEEEEEEERRRRRRRRRRRRRRRRROOOOOOOOOOOOOOOOOOOOOOOOOOOO");
      print(e);
    }
    notifyListeners();
  }

  Future<void> updatePerson(Person person) async {
    try {
      final docRef = _db.doc(person.id);
      await docRef.update({
        "name": person.name,
        "age": person.age,
        "date": Timestamp.fromDate(person.dataNascimento!),
      });
    } catch (erro) {
      print("EEEEEERRRRRRRRRRRROOOOOOOOOOOOOO");
    }
    notifyListeners();
  }
}
