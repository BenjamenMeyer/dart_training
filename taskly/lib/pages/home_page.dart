import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/task.dart';

class HomePage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }
}

class _HomePageState extends State<HomePage> {
  late double _deviceHeight;
  late double _deviceWidth;

  Box? _box;
  String? _newTaskContent;

  _HomePageState();

  @override
  Widget build(BuildContext context) {
    var mediaSize = MediaQuery.of(context).size;
    _deviceWidth = mediaSize.width;
    _deviceHeight = mediaSize.height;

    print("Task Content: $_newTaskContent");

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        toolbarHeight: _deviceHeight * 0.15,
        title: const Text(
            "Taskly",
            style: TextStyle(
              fontSize: 25,
            ),
        ),
      ),
      body: _taskView(),
      floatingActionButton: _addTaskButton(),
    );
  }

  Widget _taskView() {
    return FutureBuilder(
        future: Hive.openBox("tasks"),
        builder: (BuildContext _context, AsyncSnapshot _snap) {
          //if (_snap.connectionState == ConnectionState.done) {
          if (_snap.hasData) {
            _box = _snap.data;
            return _taskList();
          } else {
            return const Center(
              child: CircularProgressIndicator()
            );
          }
        },
    );
  }

  Widget _taskList() {
    /*
    // Add data using the following:
    Task _newTask = Task(
      content: "Eat Pizza!",
      timestamp: DateTime.now(),
      done: false,
    );
    _box?.add(_newTask.toMap());
    */

    if (_box == null) {
      return ListTile(
        title: Text(
          "Please create a task",
          style: TextStyle(
            decoration: TextDecoration.none,
          ),
        ),
        subtitle: Text(
          DateTime.now().toString(),
        ),
        trailing: Icon(
          Icons.check_box_outline_blank_outlined,
          color: Colors.blue,
        ),
      );
    }

    List tasks = _box!.values.toList();
    return ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (BuildContext _context, int _index ) {
          var task = Task.fromMap(tasks[_index]);
          return ListTile(
            title: Text(
              task.content,
              style: TextStyle(
                decoration: task.done ? TextDecoration.lineThrough : TextDecoration.none,
              ),
            ),
            subtitle: Text(
              task.timestamp.toString(),
            ),
            trailing: Icon(
              task.done ? Icons.check_box_outlined : Icons.check_box_outline_blank_outlined,
              color: Colors.blue,
            ),
            onTap: () {
              task.done = !task.done;
              _box!.putAt(_index, task.toMap());
              setState(() {});
            },
            onLongPress: () {
              _box!.deleteAt(_index);
              setState(() {});
            },
          );
        }
    );

    /* old method
    return ListView(
      children: [
         ListTile(
          title: const Text(
            "Do Laundry",
            style: TextStyle(
            decoration: TextDecoration.lineThrough,
            ),
          ),
          subtitle: Text(
            DateTime.now().toString(),
          ),
          trailing: const Icon(
            Icons.check_box_outlined,
            color: Colors.blue,
          ),
        ),
      ],
    );
    */
  }

  Widget _addTaskButton() {
    return FloatingActionButton(
        backgroundColor: Colors.lightBlueAccent,
        onPressed: _displayTaskPopup,
        child: Icon(
          Icons.add,
          color: Colors.deepPurple,
        ),
    );
  }

  void _displayTaskPopup() {
    showDialog(
        context: context,
        builder: (BuildContext _context) {
          return AlertDialog(
            title: const Text("Add new task"),
            content: TextField(
              onSubmitted: (String _value) {
                if (_newTaskContent != null) {
                  _box!.add(
                    Task(
                      content: _newTaskContent!,
                      timestamp: DateTime.now(),
                      done: false,
                    ).toMap(),
                  );
                  setState(
                          () {
                        _newTaskContent = null;
                        Navigator.pop(_context);
                      }
                  );
                }
              },
              onChanged: (String _value) {
                setState(() {
                  _newTaskContent = _value;
                });
              },
            ),
          );
        },
    );
  }
}