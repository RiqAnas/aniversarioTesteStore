import 'package:flutter/material.dart';
import 'package:testestore/models/person.dart';

class Grouppersonspage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Person> group =
        ModalRoute.of(context)?.settings.arguments as List<Person>;

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: Text("Teste"), centerTitle: true),
      body: ListView.builder(
        itemCount: group.length,
        itemBuilder: (context, index) {
          return Card(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(group[index].name!),
                      Text("Idade: ${group[index].age}"),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
