import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================================
// MAIN APP WITH GLOBAL THEME
// ================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Info App',

      // GLOBAL THEME
      theme: ThemeData(
        primarySwatch: Colors.green,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            minimumSize: const Size(100, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),

        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ),

      home: const MyHomePage(),
    );
  }
}

// ================================
// HOME PAGE (STATEFUL)
// ================================
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  // Student information
  String studentName = "Tshepo Maqala";

  // List of subjects
  final List<String> subjects = [
    "TPG316C",
    "SOD316C",
    "CMN316C",
    "ITS316C"
  ];

  int subjectIndex = 0;

  String favoriteSubject = "TPG316C";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Student Card"),
      ),

      // BODY WITH RESPONSIVE DESIGN
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                // STUDENT INFO CARD
                StudentInfoCard(
                  studentName: studentName,
                  favoriteSubject: favoriteSubject,
                ),

                const SizedBox(height: 30),

                // CHANGE SUBJECT BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {

                      // UPDATE STATE
                      setState(() {
                        subjectIndex =
                            (subjectIndex + 1) % subjects.length;

                        favoriteSubject = subjects[subjectIndex];
                      });

                    },
                    child: const Text("Change Subject"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================================
// EXTRACTED STUDENT INFO CARD
// ================================
class StudentInfoCard extends StatelessWidget {

  final String studentName;
  final String favoriteSubject;

  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.favoriteSubject,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Icon(
              Icons.person,
              size: 80,
              color: Colors.green,
            ),

            const SizedBox(height: 10),

            Text(
              studentName,
              style: theme.textTheme.bodyLarge,
            ),

            const SizedBox(height: 10),

            Text(
              "Favorite Subject: $favoriteSubject",
              style: theme.textTheme.bodyMedium,
            ),

          ],
        ),
      ),
    );
  }
}