import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class MyLibrary extends StatefulWidget {
  const MyLibrary({super.key});

  @override
  State<MyLibrary> createState() => _MyLibraryState();
}

class _MyLibraryState extends State<MyLibrary> {
  late TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('lib');
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: box.length,
        itemBuilder: (context, i) {
          final book = box.getAt(i);
          return InkWell(
            onTap: () {
              setState(() {
                book['isRead'] =! book['isRead'];
              });
            },
            child: Dismissible(
              key: Key(book.toString()),
              child: ListTile(
                leading: Icon(book['isRead']? Icons.remove_red_eye : Icons.panorama_fish_eye),
                title: Text(book["name"]),
              ),
              onDismissed: (direction){
                // Remove the item from the data source.
                setState(() {
                  box.deleteAt(i);
                });

                // Then show a snackbar.
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('${book["name"]} dismissed')));
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          // 2. Call showModalBottomSheet
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                height: 200,
                color: Colors.white,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      TextField(
                        controller: controller,
                        autofocus: true,
                        decoration: const InputDecoration(
                          hintText: 'inter books name',
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          box.add({
                            "id": box.length + 1,
                            "name": controller.text.toString(),
                            "isRead": false,
                          });
                          controller.clear();
                          Navigator.pop(context);
                        },
                        child: Text('add'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
