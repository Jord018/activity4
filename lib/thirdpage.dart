import 'package:material_ui/material_ui.dart';
import 'package:mobile/main.dart';
import 'package:mobile/secondpage.dart';

class ThirdPage extends StatefulWidget {
  const ThirdPage({super.key});

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Page')),
      body: Center(
        child: Column(children: [Text('This is the third page.'),btnmainpage(context),btnsecondpage(context),btnBack(context)])
    ));
  }
  Widget btnmainpage(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.push(
   context, 
   MaterialPageRoute(builder: (context) => MyHomePage(title: 'Home Page')),
   ),
    child: Text('Go to Main Page'));
    
    Widget btnsecondpage(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.push(
   context, 
   MaterialPageRoute(builder: (context) {return SecondPage();}),
   ).then((_) => print('Returned from Page 2 to page 3')),
    child: Text('Go to Second Page'));

    Widget btnBack(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.pop(context),
      child: Text('Back')
    );
}
