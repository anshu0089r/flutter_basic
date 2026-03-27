import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

//  MAIN APP
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student App',

      // 🔥 THEME CHANGED TO MATCH REFERENCE
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),

      home: HomePage(),
    );
  }
}


class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int attendance = 80;
//Lists of subjects
  List<String> subjects = [
    "Mathematics",
    "Physics",
    "Chemistry",
    "Data Structures",
    "Operating System",
    "Computer Networks",
    "DBMS",
    "Software Engineering",
  ];

  // function to update attendance
  void increaseAttendance() {
    setState(() {
      attendance++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("Student Dashboard"),
      ),

      // Scroll the app when there will be lots of content inside single screen
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Here image of widget is used to show and it is fitted in box
            Image.asset(
              "assets/images/abesit.jpg",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            SizedBox(height: 10),

            Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                "ABES Institute of Technology",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            //This is  profile section of a student in the dashboard
            Row(
              children: [

                SizedBox(width: 10),

                // ✅ YOUR IMAGE IN CIRCLE AVATAR
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.deepPurple,

                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage("assets/images/myphoto.png"),// Used my own image inside the circle avatar background
                  ),
                ),

                SizedBox(width: 10),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Anshu Raj", style: TextStyle(fontSize: 18)),
                    Text("Course: B.Tech (CSE)"),
                  ],
                )
              ],
            ),

            SizedBox(height: 20),

            // 🔥 SAME CONTENT + NEW 2x2 LAYOUT
            Column(
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InfoCard(title: "Students", value: "120"),
                    InfoCard(title: "Assignments", value: "15"),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InfoCard(title: "Attendance", value: "$attendance%"),
                    InfoCard(title: "Subjects", value: "${subjects.length}"),
                  ],
                ),

              ],
            ),

            SizedBox(height: 20),

            // This is the simple elevated button
            Center(
              child: ElevatedButton(
                onPressed: increaseAttendance,
                child: Text("Mark Attendance"),
              ),
            ),

            SizedBox(height: 20),

            // grid view along with grid items
            Padding(
              padding: EdgeInsets.all(10),
              child: Text("Quick Actions", style: TextStyle(fontSize: 18)),
            ),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: BouncingScrollPhysics(),

              children: [
                gridItem(Icons.book, "Notes"),
                gridItem(Icons.assignment, "Assignments"),
                gridItem(Icons.quiz, "Quiz"),
                gridItem(Icons.person, "Profile"),
              ],
            ),

            SizedBox(height: 20),

            // Here subjects are listed
            Padding(
              padding: EdgeInsets.all(10),
              child: Text("Subjects", style: TextStyle(fontSize: 18)),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: subjects.length,

              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(Icons.book),
                  title: Text(subjects[index]),
                );
              },
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

// here grid items are listed
  Widget gridItem(IconData icon, String title) {
    return Container(
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade100,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 30),
          SizedBox(height: 5),
          Text(title),
        ],
      ),
    );
  }
}

// -------------------- STATELESS WIDGET --------------------
class InfoCard extends StatelessWidget {

  String title;
  String value;

  InfoCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 140,
      margin: EdgeInsets.all(8),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),

        // 🔥 GRADIENT MATCHING REFERENCE
        gradient: LinearGradient(
          colors: [
            Colors.deepPurple,
            Colors.blueAccent,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 5,
            offset: Offset(2, 2),
          )
        ],
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 5),

          Text(
            title,
            style: TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}