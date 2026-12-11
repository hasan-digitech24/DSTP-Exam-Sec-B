import 'package:flutter/material.dart';

void main() => runApp(const CatalogueApp());

class CatalogueApp extends StatelessWidget {
  const CatalogueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'B2 Q2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const CatalogueScreen(),
    );
  }
}

class CatalogueScreen extends StatelessWidget {
  const CatalogueScreen({super.key});

  static final List<String> courses =
      List.generate(40, (i) => 'Course ${i + 1}');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Text(
              'Available Courses',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search courses',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          // wrap list view in scroll view and close the scroll of list view builder with shrinkwrap and physics. Also wrap SingleChildScrollView with expanded so now it take only the available column height
          Expanded(
            child: SingleChildScrollView(
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: courses.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(courses[index]),
                    subtitle: Text('${(index % 4) + 2} weeks'),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
