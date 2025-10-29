import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/models/group.dart';
import 'package:testestore/models/groupList.dart';
import 'package:testestore/models/person.dart';
import 'package:testestore/models/personList.dart';

class Persontogroupdialog extends StatefulWidget {
  @override
  State<Persontogroupdialog> createState() => _PersontogroupdialogState();
  final Group group;

  Persontogroupdialog({required this.group});
}

class _PersontogroupdialogState extends State<Persontogroupdialog> {
  bool _checked = false;

  List<Person> _personList = [];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Grouplist>(context);
    final list = Provider.of<Personlist>(context).items;

    // TODO: implement build
    return SimpleDialog(
      title: const Text("Adiconar pessoas ao grupo"),
      elevation: 2,
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.3,
          width: double.maxFinite,
          child: ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) => Container(
              child: Column(
                children: [
                  Divider(),
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(list[index].name!),
                      ),
                      Spacer(),
                      Checkbox(
                        value: _checked,
                        onChanged: (newCheck) {
                          setState(() {
                            _checked = newCheck!;
                          });
                          if (_checked == true) {
                            _personList.add(list[index]);
                          } else {
                            _personList.remove(list[index]);
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                _personList.forEach(
                  (pes) => provider.addPersonToGroup(widget.group.id!, pes),
                );
                Navigator.of(context).pop();
              },
              child: const Text("Salvar"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Voltar"),
            ),
          ],
        ),
      ],
    );
  }
}
