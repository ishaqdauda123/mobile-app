import 'package:flutter/material.dart';

void main() {
  runApp(StudentInfoApp());
}

class StudentInfoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentDashboard(),
    );
  }
}

class StudentDashboard extends StatefulWidget {
  @override
  _StudentDashboardState createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int studentCount = 0;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String errorMessage = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Info Manager")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // a. Welcome Dashboard
            Text(
              "Dauda Ishaq\nBSc Computer Science\nUniversity of Ghana",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: "Roboto",
              ),
            ),
            SizedBox(height: 20),

            // b. Interactive Notification
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Hello, Dauda Ishaq! Welcome to the Student Info Manager."),
                  ),
                );
              },
              child: Text("Show Alert"),
            ),
            SizedBox(height: 20),

            // c. Student Counter
            Text(
              "Students Enrolled: $studentCount",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {
                      setState(() {
                        studentCount++;
                      });
                    },
                    icon: Icon(Icons.add, size: 30)),
                IconButton(
                    onPressed: () {
                      if (studentCount > 0) {
                        setState(() {
                          studentCount--;
                        });
                      }
                    },
                    icon: Icon(Icons.remove, size: 30)),
              ],
            ),
            SizedBox(height: 20),

            // d. Student Login Form
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Password"),
            ),
            ElevatedButton(
              onPressed: () {
                String email = emailController.text;
                String password = passwordController.text;

                setState(() {
                  if (!email.contains("@")) {
                    errorMessage = "Email must contain @";
                  } else if (password.length < 6) {
                    errorMessage = "Password must be at least 6 characters";
                  } else {
                    errorMessage = "Login Successful!";
                  }
                });
              },
              child: Text("Login"),
            ),
            if (errorMessage.isNotEmpty)
              Text(errorMessage, style: TextStyle(color: Colors.red)),
            SizedBox(height: 20),

            // e. Profile Picture Display
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                "https://i.pravatar.cc/300",
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            )
          ],
        ),
      ),
    );
  }
}
