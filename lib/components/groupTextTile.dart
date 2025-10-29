import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:testestore/components/personToGroupDialog.dart';
import 'package:testestore/models/group.dart';
import 'package:testestore/models/groupList.dart';
import 'package:testestore/models/person.dart';

import 'package:testestore/utils/appRoutes.dart';

// ignore: must_be_immutable
class Grouptexttile extends StatelessWidget {
  Group group;

  Grouptexttile({required this.group});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return GestureDetector(
      onTap: () async {
        List<Person> listP = await Provider.of<Grouplist>(
          context,
          listen: false,
        ).loadPersonsPerGroup(group.id!);
        Navigator.of(
          context,
        ).pushNamed(Approutes.GROUPPERSONSPAGE, arguments: listP);
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(group.name),
              Spacer(),
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => Persontogroupdialog(group: group),
                  );
                },
                icon: Icon(Icons.add),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
