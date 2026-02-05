import 'package:dio/dio.dart';
import 'package:dio_demo/api/dio_client.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const PostPage(),
    );
  }
}

class PostPage extends StatefulWidget {
  const PostPage({super.key});

  @override
  PostPageState createState() => PostPageState();
}

class PostPageState extends State<PostPage> {
  List posts = [];
  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  void fetchPosts() async {
    try {
      Response<dynamic> response = await dio.get(
        'https://jsonplaceholder.typicode.com/users',
      );
      setState(() {
        posts = response.data;
      });
    } catch (e) {
      print('Error: $e');
    }
  }

  void addPost() async {
    try {
      Response<dynamic> response = await dio.post(
        'https://jsonplaceholder.typicode.com/users',
        data: {'name': 'Kayblis', 'email': '114514@1919810', 'id': 1},
      );
      print('PostCreateed: ${response.data} ');
      setState(() {
        posts.add(response.data);
      });
    } catch (e) {
      print('Error $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text(posts[index]['name'] ?? 'No name'),
                  subtitle: Text(posts[index]['email'] ?? 'No email'),
                );
              },
            ),
          ),
          ElevatedButton(onPressed: addPost, child: Text('Addpost')),
        ],
      ),
    );
  }
}
