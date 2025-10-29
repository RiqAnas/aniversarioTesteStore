import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:testestore/models/person.dart';
import 'package:testestore/models/personList.dart';

class Addperson extends StatefulWidget {
  @override
  State<Addperson> createState() => _AddpersonState();
}

class _AddpersonState extends State<Addperson> {
  final _nameController = TextEditingController();

  bool _isEdit = false;
  bool _isInit = false;

  Person? _persona;

  DateTime? _dateC;

  _showDate() {
    showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      } else {
        setState(() {
          _dateC = pickedDate;
        });
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInit) {
      Object? person = ModalRoute.of(context)?.settings.arguments;
      if (person != null) {
        _isEdit = true;
        _persona = person as Person;
        _dateC = _persona?.dataNascimento ?? DateTime.now();
        _nameController.text = _persona?.name ?? '';
      }
      _isInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    Personlist provider = Provider.of<Personlist>(context);
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? "Editar" : "Adicionar"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              if (_nameController.text.isNotEmpty && _dateC != DateTime.now()) {
                if (!_isEdit) {
                  int _age;
                  if (provider.dateComparer(_dateC!)) {
                    _age = DateTime.now().year - _dateC!.year - 1;
                  } else {
                    _age = (DateTime.now().year - _dateC!.year);
                  }
                  Person pessoa = Person(
                    age: _age,
                    name: _nameController.text,
                    dataNascimento: _dateC,
                  );
                  await Provider.of<Personlist>(
                    context,
                    listen: false,
                  ).addPerson(pessoa);
                } else {
                  int _age;
                  if (provider.dateComparer(_dateC!)) {
                    _age = DateTime.now().year - _dateC!.year - 1;
                  } else {
                    _age = (DateTime.now().year - _dateC!.year);
                  }

                  Person pessoa = Person(
                    id: _persona!.id,
                    age: _age,
                    name: _nameController.text,
                    dataNascimento: _dateC,
                  );
                  await Provider.of<Personlist>(
                    context,
                    listen: false,
                  ).updatePerson(pessoa);
                }
                Navigator.of(context).pop();
              }
            },
            icon: Icon(Icons.save_outlined),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _nameController,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(label: Text("Nome*")),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: FittedBox(
              child: Row(
                children: [
                  const Text("Selecione a data de nascimento: "),
                  ElevatedButton(
                    onPressed: _showDate,
                    child: const Text("Selecionar data"),
                  ),
                ],
              ),
            ),
          ),
          if (_dateC != null)
            Chip(label: Text(DateFormat("dd/MM/y").format(_dateC!))),
        ],
      ),
    );
  }
}
