import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/models/group.dart';
import 'package:testestore/models/groupList.dart';

class Addgroup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    TextEditingController _controller = TextEditingController();
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text("Novo grupo"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              if (_controller.text.isNotEmpty) {
                final grou = Group(name: _controller.text);
                await Provider.of<Grouplist>(
                  context,
                  listen: false,
                ).addGroup(grou);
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
              decoration: InputDecoration(label: const Text("Nome do grupo")),
              controller: _controller,
            ),
          ),
        ],
      ),
    );
  }
}
