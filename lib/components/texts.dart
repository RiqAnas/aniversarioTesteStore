import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/models/personList.dart';
import 'package:testestore/utils/appRoutes.dart';

class Texts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Personlist>(context);
    final list = provider.items;
    // TODO: implement build
    return list.isEmpty
        ? Center(child: const Text("Lista Vazia"))
        : ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              return Card(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: CircleAvatar(),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            list[index].name!.substring(0, 1).toUpperCase() +
                                list[index].name!.substring(1),
                          ),
                          Text(
                            "Idade: ${list[index].age.toString()} anos",
                            style: TextStyle(color: Colors.blueGrey),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    provider.dateChecker(list[index].dataNascimento!)
                        ? Icon(Icons.cake, color: Colors.pink)
                        : Container(),
                    IconButton(
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pushNamed(Approutes.ADDPAGE, arguments: list[index]);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                  ],
                ),
              );
            },
          );
  }
}
