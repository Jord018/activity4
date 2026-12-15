import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile/main.dart';
import 'package:mobile/thirdpage.dart';
class SecondPage extends StatefulWidget {
  const SecondPage({super.key});
  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Second Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(children: [Text('This is the second page.'),btnmainpage(context),btnthirdpage(context),btnBack(context)])
    ));
  }

  Widget btnmainpage(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.push(
   context, 
   MaterialPageRoute(builder: (context) => MyHomePage(title: 'Home Page')),
   ),
    child: Text('Go to Main Page'));
    
    Widget btnthirdpage(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.push(
   context, 
   MaterialPageRoute(builder: (context) {return ThirdPage();}),
   ),
    child: Text('Go to Third Page'));
    Widget btnBack(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.pop(context),
      child: Text('Back')
    );
}