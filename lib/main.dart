import 'package:material_ui/material_ui.dart';
import 'package:mobile/secondpage.dart';
import 'package:mobile/thirdpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Page Connection'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(children: [Text('This is the home page.'),btnsecondpage(context),btnthirdpage(context),btnBack(context)])
      )
    );
  }
    Widget btnsecondpage(BuildContext context) => TextButton(
      onPressed: ()=>  Navigator.push(
   context, 
   MaterialPageRoute(builder: (context) => SecondPage()),
   ),
    child: Text('Go to Second Page'));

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

