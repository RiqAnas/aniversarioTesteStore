import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/components/groupTexts.dart';
import 'package:testestore/models/groupList.dart';
import 'package:testestore/models/personList.dart';
import 'package:testestore/utils/appRoutes.dart';

class Grouppage extends StatefulWidget {
  @override
  State<Grouppage> createState() => _GrouppageState();
}

class _GrouppageState extends State<Grouppage> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isLoading = true;

    Provider.of<Personlist>(context, listen: false).loadPerson();
    Provider.of<Grouplist>(context, listen: false).loadGroup().then((_) {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return _isLoading
        ? Center(child: CircularProgressIndicator())
        : Scaffold(
            appBar: AppBar(
              title: const Text("Grupos"),
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(Approutes.ADDGROUPPAGE);
                  },
                  icon: Icon(Icons.group_add),
                ),
              ],
            ),
            body: Grouptexts(),
          );
  }
}
