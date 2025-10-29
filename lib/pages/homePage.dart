import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testestore/components/texts.dart';
import 'package:testestore/models/personList.dart';
import 'package:testestore/utils/appRoutes.dart';

class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomepageState();
}

bool _loading = false;

class _HomepageState extends State<Homepage> {
  Future<void> _refresh() async {
    Provider.of<Personlist>(context, listen: false).loadPerson();
  }

  @override
  void initState() {
    super.initState();
    _loading = true;
    Provider.of<Personlist>(context, listen: false).loadPerson().then((_) {
      setState(() {
        _loading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teste Store"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(Approutes.ADDPAGE);
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: Center(child: _loading ? CircularProgressIndicator() : Texts()),
      ),
    );
  }
}
