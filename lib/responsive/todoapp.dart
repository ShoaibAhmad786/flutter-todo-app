import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class todoapp extends StatefulWidget {
  const todoapp({super.key});

  @override
  State<todoapp> createState() => _todoappState();
}

class _todoappState extends State<todoapp> {
  List<String> tasks = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadtasks();
  }

  loadtasks() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      tasks = prefs.getStringList('task') ?? [];
    });
  }

  void saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('key', tasks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Tasks")),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return Dismissible(
              key: Key(tasks[index]),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
              ),
              onDismissed: (direction) {
                setState(() {
                  tasks.removeAt(index);

                  saveTasks();
                });
              },
              child: ListTile(
                title: Text(tasks[index]),
              ));
        },
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            addtask();
          },
          child: const Icon(Icons.add)),
    );
  }

  void addtask() {
    showDialog(
      context: context,
      builder: (context) {
        TextEditingController controller = TextEditingController();
        return AlertDialog(
          title: const Text("Add Task"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(hintText: "Add Task"),
          ),
          actions: [
            TextButton(
                onPressed: () {
                  setState(() {
                    tasks.add(controller.text);
                  });
                  Navigator.pop(context);
                },
                child: const Text("Add"))
          ],
        );
      },
    );
  }
}
