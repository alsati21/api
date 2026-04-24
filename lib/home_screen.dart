import 'package:api/bloc_user/cubit_user.dart';
import 'package:api/bloc_user/state_user.dart';
import 'package:api/user.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<User> getAllUsers = [];

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CubitUser>(context).getAllUser();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "HomePage",
          style: TextStyle(fontSize: 16, color: Colors.red),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CubitUser, StateUser>(
        builder: (context, state) {
          if (state is loeadedGetAllUsers) {
            getAllUsers = state.getAllUser;

            return ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: getAllUsers.length,
              itemBuilder: (context, index) {
                final user = getAllUsers[index];

                return Card(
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
                            user.gender == "male"
                                ? Icons.male
                                : Icons.female,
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
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: user.status == "active"
                                          ? Colors.green
                                          : Colors.red,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      user.status!,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },

      ),

    );
  }
}
