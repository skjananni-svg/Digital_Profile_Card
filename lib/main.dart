import 'package:flutter/material.dart';

void main() {
  runApp(buildProfileApp());
}

Widget buildProfileApp() {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: BoxConstraints(maxWidth: 400),
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.indigo,
                      child: Icon(Icons.person, color: Colors.white, size: 36),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Jan',
                                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.verified, color: Colors.blue, size: 18),
                            ],
                          ),
                          Text(
                            'Computer Science Student',
                            style: TextStyle(color: Colors.grey),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Divider(),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Column(children: [Text('42', style: TextStyle(fontWeight: FontWeight.bold)), Text('Posts')]),
                    ),
                    Expanded(
                      child: Column(children: [Text('1.2k', style: TextStyle(fontWeight: FontWeight.bold)), Text('Followers')]),
                    ),
                    Expanded(
                      child: Column(children: [Text('180', style: TextStyle(fontWeight: FontWeight.bold)), Text('Following')]),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(onPressed: () {}, child: Text('Follow')),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: OutlinedButton(onPressed: () {}, child: Text('Message')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
