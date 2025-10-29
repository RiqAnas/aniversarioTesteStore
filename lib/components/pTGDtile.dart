import 'package:flutter/material.dart';
import 'package:testestore/models/person.dart';

class Ptgdtile extends StatefulWidget {
  final Person person;

  Ptgdtile({required this.person});

  @override
  State<Ptgdtile> createState() => _PtgdtileState();
}

class _PtgdtileState extends State<Ptgdtile> {
  bool _checked = false;
  List<Person> _personList = [];
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      child: Column(
        children: [
          Divider(),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(widget.person.name!),
              ),
              Spacer(),
              Checkbox(
                value: _checked,
                onChanged: (newCheck) {
                  setState(() {
                    _checked = newCheck!;
                  });
                  if (_checked == true) {
                    _personList.add(widget.person);
                  } else {
                    _personList.remove(widget.person);
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
