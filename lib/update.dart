import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const UpdatePage(id: 'Flutter Demo Home Page'),
    );
  }
}

class UpdatePage extends StatefulWidget {
  const UpdatePage({
    super.key,
    this.id,
  });

  final String? id;

  @override
  State<UpdatePage> createState() => _UpdatePageState();
}

class _UpdatePageState extends State<UpdatePage> {
  var collection;
  var box;
  var data = [];

  var id;
  var title;

  TextEditingController? controller_title = TextEditingController();

  @override
  void initState() {
    super.initState();
    id = widget.id;
    // print(widget.id);
    on_read(id);
  }

  Future<void> on_read(id) async {
    collection = await BoxCollection.open("db", {"box"});
    box = await collection.openBox("box");
    data = await box.get("data") ?? [];

    title = data.where((e) {
      return e["id"] == id;
    }).first['title'];

    controller_title!.text = title;
    print(title);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Update"),
      ),
      body: Column(
        children: [
          TextField(
            controller: controller_title,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                onPressed: on_cancel,
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: on_update,
                child: Text("Update"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void on_cancel() {
    Navigator.pop(context);
  }

  Future<void> on_update() async {
    data.where((e) {
      return e["id"] == id;
    }).first['title'] = controller_title!.text;

    await box.put("data", data);

    Navigator.pop(context, true);
  }
}
