import 'package:api/bloc_user/bloc_add_user/cubit_new_user.dart';
import 'package:api/bloc_user/bloc_add_user/state_new_user.dart' as add_user_state;
import 'package:api/bloc_user/bloc_delete_user/cubit_delete_user.dart';
import 'package:api/bloc_user/bloc_delete_user/state_delete_user.dart' as delete_user_state;
import 'package:api/bloc_user/bloc_detiles_user/cubit_user_detiles.dart';
import 'package:api/my_repo.dart';
import 'package:api/network_exceptions.dart';
import 'package:api/user.dart';
import 'package:api/web_services.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc_user/bloc_get_all_users/cubit_get_all_users.dart';
import 'bloc_user/bloc_get_all_users/state_get_all_users.dart';
import 'ditiles_user.dart';

const String kGoRestApiToken = 'e20bc819bb2db0e3537b9b345062dd7541b1f33bb81cfbe6836422f2e8df8309';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<User> getAllUsers = [];
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController statusController = TextEditingController();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CubitUser>(context).getAllUser();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    genderController.dispose();
    statusController.dispose();
    super.dispose();
  }

  void _showAddUserDialog() {
    final cubitNewUser = BlocProvider.of<CubitNewUser>(context);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Add New User'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: genderController,
                decoration: InputDecoration(labelText: 'Gender (male/female)'),
              ),
              TextField(
                controller: statusController,
                decoration: InputDecoration(
                  labelText: 'Status (active/inactive)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newUser = User(
                name: nameController.text,
                email: emailController.text,
                gender: genderController.text,
                status: statusController.text,
              );
              cubitNewUser.addUser(
                newUser,
                kGoRestApiToken,
              );
              Navigator.pop(dialogContext);
              nameController.clear();
              emailController.clear();
              genderController.clear();
              statusController.clear();
            },
            child: Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        backgroundColor: Colors.blue.shade600,
        title: Text(
          "User Management",
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add, color: Colors.white),
            onPressed: _showAddUserDialog,
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<CubitNewUser, add_user_state.StateUser<User>>(
            listener: (context, state) {
              if (state is add_user_state.Success<User>) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('User added successfully')),
                );
                BlocProvider.of<CubitUser>(context).getAllUser();
              } else if (state is add_user_state.Error<User>) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      NetworkExceptions.getErrorMessage(state.networkException),
                    ),
                    backgroundColor: Colors.red.shade700,
                  ),
                );
              }
            },
          ),
          BlocListener<CubitDeleteUser, delete_user_state.StateUser<dynamic>>(
            listener: (context, state) {
              if (state is delete_user_state.Success<dynamic>) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('User deleted successfully')),
                );
                BlocProvider.of<CubitUser>(context).getAllUser();
              } else if (state is delete_user_state.Error<dynamic>) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      NetworkExceptions.getErrorMessage(state.networkException),
                    ),
                    backgroundColor: Colors.red.shade700,
                  ),
                );
              }
            },
          ),
        ],
        child: BlocBuilder<CubitUser, StateUser<List<User>>>(
          builder: (context, state) {
            if (state is Loading<List<User>>) {
              return Center(child: CircularProgressIndicator());
            } else if (state is Success<List<User>>) {
              getAllUsers = state.data;

              return ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: getAllUsers.length,
                itemBuilder: (context, index) {
                  final user = getAllUsers[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider(
                            create: (context) =>
                                CubitUserDetiles(MyRepo(WebServices(Dio()))),
                            child: DitilesUser(userId: user.id!),
                          ),
                        ),
                      );
                    },
                    child: Card(
                      elevation: 6,
                      margin: EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: LinearGradient(
                            colors: user.status == "active"
                                ? [Colors.green.shade300, Colors.green.shade100]
                                : [Colors.grey.shade400, Colors.grey.shade200],
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.white,
                              child: Icon(
                                user.gender == "male" ? Icons.male : Icons.female,
                                color: user.gender == "male"
                                    ? Colors.blue
                                    : Colors.pink,
                                size: 30,
                              ),
                            ),
                            SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.name ?? "",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 6),

                                  Text(
                                    user.email ?? "",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54,
                                    ),
                                  ),

                                  SizedBox(height: 8),

                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: user.status == "active"
                                              ? Colors.green
                                              : Colors.red,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          user.status ?? '',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                final deleteCubit =
                                    BlocProvider.of<CubitDeleteUser>(context);
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: Text('Delete User'),
                                    content: Text(
                                      'Are you sure you want to delete this user?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(dialogContext),
                                        child: Text('Cancel'),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          deleteCubit.deleteUser(
                                            user.id!,
                                            kGoRestApiToken,
                                          );
                                          Navigator.pop(dialogContext);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                        ),
                                        child: Text('Delete'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              icon: Icon(Icons.delete_forever, color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            } else if (state is Error<List<User>>) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${NetworkExceptions.getErrorMessage(state.networkException)}',
                    ),
                    ElevatedButton(
                      onPressed: () =>
                          BlocProvider.of<CubitUser>(context).getAllUser(),
                      child: Text('Retry'),
                    ),
                  ],
                ),
              );
            } else {
              return Center(child: Text('No data'));
            }
          },
        ),
      ),
    );
  }
}
