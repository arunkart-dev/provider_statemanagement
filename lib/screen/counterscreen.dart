import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemanagement/model/countermodel.dart';

class Counterscreen extends StatelessWidget {
  const Counterscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cunt = Provider.of<Counter>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Provider example'),
        foregroundColor: Colors.white,
      ),
      body: Center(child: Text('Counter : ${cunt.count}')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          cunt.increment();
        },
        child: Text('+',style: TextStyle(fontSize: 20),),
      ),
    );
  }
}
