import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: Home()));
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Column(
        children: [
          Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbJCr-9GqYal1-7_b0ZvC6kTU50pjt1JVLvw&s',
            width: 200,
            height: 200,
          ),
          Text(
            "Jirapat Khamtonwong 39",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Sbac()),
                );
                print("Going to Sbac!");
              },
              child: Text("Next"),
            ),
          ),
        ],
      ),
    );
  }
}

class Sbac extends StatelessWidget {
  const Sbac({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sbac Page")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            print("Going back!");
          },
          child: Text("Back"),
        ),
      ),
    );
  }
}
