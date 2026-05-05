import 'package:api/bloc_user/bloc_detiles_user/cubit_user_detiles.dart';
import 'package:api/user.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc_user/bloc_detiles_user/state_user_detiles.dart';
import 'network_exceptions.dart';

class DitilesUser extends StatefulWidget {
  final int userId;
  DitilesUser({super.key, required this.userId});

  @override
  State<DitilesUser> createState() => _DitilesUserState();
}

class _DitilesUserState extends State<DitilesUser> {
  User single = User();

  @override
  void initState() {
    super.initState();
    BlocProvider.of<CubitUserDetiles>(context).getSingleUser(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: Text("User Details"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),

      body: BlocBuilder<CubitUserDetiles, StateUser<User>>(
        builder: (context, state) {
          if (state is Loading<User>) {
            return Center(child: CircularProgressIndicator());
          } else if (state is Success<User>) {
            single = state.data;

            return SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 30),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: single.status == "active"
                            ? [Colors.green, Colors.green.shade200]
                            : [Colors.grey, Colors.grey.shade400],
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white,
                          child: Icon(
                            single.gender == "male" ? Icons.male : Icons.female,
                            size: 40,
                            color: single.gender == "male"
                                ? Colors.blue
                                : Colors.pink,
                          ),
                        ),
                        SizedBox(height: 12),

                        Text(
                          single.name ?? "",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 6),

                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: single.status == "active"
                                ? Colors.green.shade800
                                : Colors.red,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            single.status ?? "",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _buildItem(
                              icon: Icons.email,
                              title: "Email",
                              value: single.email ?? "",
                            ),

                            Divider(),

                            _buildItem(
                              icon: Icons.person,
                              title: "Gender",
                              value: single.gender ?? "",
                            ),

                            Divider(),

                            _buildItem(
                              icon: Icons.badge,
                              title: "ID",
                              value: single.id.toString(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else if (state is Error<User>) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${NetworkExceptions.getErrorMessage(state.networkException)}'),
                  ElevatedButton(
                    onPressed: () => BlocProvider.of<CubitUserDetiles>(context).getSingleUser(widget.userId),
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
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          child: Icon(icon, color: Colors.black54),
        ),
        SizedBox(width: 12),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontSize: 12, color: Colors.grey)),
            SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}
