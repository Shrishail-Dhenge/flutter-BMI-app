import 'package:flutter/material.dart';
import 'db_helper.dart';
import 'user_model.dart';
import 'add_user_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<UserModel> users = [];

  void loadUsers() async {
    final data = await DBHelper().getUsers();
    setState(() {
      users = data;
    });
  }

  void deleteUser(int id) async {
    await DBHelper().deleteUser(id);
    loadUsers();
  }

  Color getColor(String result) {
    if (result == "Underweight") return Colors.yellow.shade200;
    if (result == "Healthy") return Colors.green.shade200;
    return Colors.red.shade200; // Overweight
  }

  @override
  void initState() {
    super.initState();
    loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("BMI App")),
      body: users.isEmpty
          ? const Center(child: Text("No users yet"))
          : ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          return Card(
            color: getColor(user.result), // background color by result
            child: ListTile(
              title: Text(user.name),
              subtitle: Text(
                  "Weight: ${user.weight} kg, Height: ${user.height} cm"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(user.result,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteUser(user.id!);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          bool? refresh = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddUserPage()),
          );
          if (refresh == true) {
            loadUsers();
          }
        },
      ),
    );
  }
}