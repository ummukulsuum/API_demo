import 'package:api_practice/controller/users_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context);
    final users = provider.users;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 222, 221, 221),
        title: Text('REST API Call (Provider)'),
      ),

      body: users.isEmpty
          ? Center(child: Text("Press the button to load users"))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                final name = user['name']['first'];
                final email = user['email'];
                final imageUrl = user['picture']['thumbnail'];

                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.network(imageUrl),
                  ),
                  title: Text(name),
                  subtitle: Text(email),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          provider.fetchUsers();
        },
        child: Icon(Icons.cloud_download),
      ),
    );
  }
}
