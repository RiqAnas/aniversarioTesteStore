import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:testestore/models/group.dart';
import 'package:testestore/models/person.dart';

class Grouplist extends ChangeNotifier {
  final _db = FirebaseFirestore.instance.collection("grupo");

  List<Group> _groupList = [];

  List<Group> get groups {
    return [..._groupList];
  }

  Future<void> addGroup(Group group) async {
    try {
      final groupo = <String, dynamic>{"name": group.name};

      await _db.add(groupo).then((docu) => group.id = docu.id);
      _groupList.add(group);
    } catch (erro) {
      print("EEEEEEEEERRRRRRRROOOOOOOOOO");
    }
    notifyListeners();
  }

  Future<void> addPersonToGroup(String groupId, Person person) {
    return _db.doc(groupId).collection('pessoas').add(person.toMap());
  }

  Future<void> loadGroup() async {
    _groupList.clear();
    try {
      final query = await _db.get();
      final listlist = query.docs
          .map((gro) => Group.fromSnapshot(gro))
          .toList();
      listlist.forEach((gro) => _groupList.add(gro));
    } catch (erro) {
      print("EEEEEEEEEEEEEEEEEERRRRRRRRRRROOOOOOOOOOOOO");
    }
    notifyListeners();
  }

  Future<List<Person>> loadPersonsPerGroup(String groupId) async {
    final snapshot = await _db.doc(groupId).collection('pessoas').get();
    return snapshot.docs.map((doc) => Person.fromSnapshot(doc)).toList();
  }

  Future<int> personsQuantityPerGroup(String groupId) async {
    final snapshot = await _db.doc(groupId).collection('pessoas').get();
    return snapshot.docs.map((doc) => Person.fromSnapshot(doc)).toList().length;
  }
}
