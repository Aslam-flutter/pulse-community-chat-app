import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pulse_community/core/services/auth_services.dart';
import 'package:pulse_community/core/services/firebase_services.dart';
import 'package:pulse_community/model/model_page.dart';
import 'package:pulse_community/view/auth/login_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  // final List<Map<String, dynamic>> comments = [
  //   {"name": 'aslam', "comment": 'hi', "isMe": true},
  //   {"name": 'lalu', "comment": 'heloo', "isMe": false},
  // ];
  final commentCtr = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Icon(Icons.groups, color: Colors.white),
        ),
        title: Text(
          'Community',
          style: TextStyle(
            color: Colors.blue[900],
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_none_outlined,
              color: Colors.blue[900],
            ),
          ),
          IconButton(
            onPressed: () async {
              await AuthServices().signOut();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              }
            },
            icon: Icon(Icons.logout_outlined, color: Colors.blue[900]),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("comment")
                    .orderBy("date", descending: false)
                    .snapshots(),
                builder: (context, asyncSnapshot) {
                  if (asyncSnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final comments = asyncSnapshot.data!.docs;

                  if (comments.isEmpty) {
                    return Center(child: Text('No comments'));
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      DateTime time = comments[index]["date"].toDate();
                      String formattedTime = DateFormat('hh:mm a').format(time);
                      final currentUser = FirebaseAuth.instance.currentUser;

                      final commentUid =
                          comments[index]["uid"]?.toString() ?? "";

                      bool isMe = currentUser?.uid == commentUid;
                      return isMe
                          //     FirebaseAuth.instance.currentUser!.uid ==
                          //     comments[index]["uid"];
                          // return isMe
                          ? Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 0.7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green[100],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      formattedTime,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 8,
                                        color: Colors.green[600],
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            comments[index]['name'],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Text(
                                            comments[index]['comment'],
                                            softWrap: true,
                                            overflow: TextOverflow.visible,
                                            style: TextStyle(fontSize: 14),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor: Colors.white,
                                      child: Text(
                                        comments[index]['name'][0]
                                            .toString()
                                            .toUpperCase(),
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ) //////////////////////////////////
                          : Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 0.7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blue[100],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor: Colors.white,
                                      child: Text(
                                        comments[index]['name'][0]
                                            .toString()
                                            .toUpperCase(),
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Flexible(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            comments[index]['name'],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Text(
                                            comments[index]['comment'],
                                            softWrap: true,
                                            overflow: TextOverflow.visible,
                                            style: TextStyle(fontSize: 14),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      formattedTime,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 8,
                                        color: Colors.blue[300],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                    },
                    separatorBuilder: (context, index) => SizedBox(height: 2),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: commentCtr,
                decoration: InputDecoration(
                  hintText: 'Comments....',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5),
            InkWell(
              onTap: () async {
                final user = FirebaseAuth.instance.currentUser;

                if (user == null) {
                  log("User not logged in");
                  return;
                }
                final comment = commentCtr.text.trim();
                if (comment.isEmpty) return;

                final userDetails = await FirebaseFirestore.instance
                    .collection("users")
                    .doc(FirebaseAuth.instance.currentUser!.uid)
                    .get();
                final model = Commentmodel(
                  name: userDetails["name"],
                  comment: comment,
                  uid: userDetails["uid"],
                );

                await FirebaseServices().addComment(model);
                commentCtr.clear();
              },
              child: Container(
                padding: EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.green[500],
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(child: Icon(Icons.forward, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
