import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/components/groupTextTile.dart';
import 'package:testestore/models/groupList.dart';

class Grouptexts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Grouplist>(context);
    final groupList = provider.groups;

    return groupList.isEmpty
        ? Center(child: const Text("Sem grupos"))
        : ListView.builder(
            itemCount: groupList.length,
            itemBuilder: (context, index) =>
                Grouptexttile(group: groupList[index]),
          );
  }
}
