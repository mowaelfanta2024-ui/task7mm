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

      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.teal,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.teal,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
      ),

      themeMode: ThemeMode.system,

      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int currentIndex = 0;

  void showSnack() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Hello from SnackBar"),
      ),
    );
  }

  void showAlert() {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                const Text(
                  "Alert Dialog",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  "Are you sure you want to proceed?",
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Cancel"),
                    ),

                    const SizedBox(width: 10),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Yes"),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  void showSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          height: 250,
          alignment: Alignment.center,
          child: const Text(
            "Modal BottomSheet",
            style: TextStyle(fontSize: 30),
          ),
        );
      },
    );
  }

  Widget homePage() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [

          const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.people), text: "Pop-ups"),
              Tab(icon: Icon(Icons.info), text: "Info"),
            ],
          ),

          Expanded(
            child: TabBarView(
              children: [

                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      ElevatedButton(
                        onPressed: showSnack,
                        child: const Text("Show SnackBar"),
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: showAlert,
                        child: const Text("Show AlertDialog"),
                      ),

                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: showSheet,
                        child: const Text("Show BottomSheet"),
                      ),
                    ],
                  ),
                ),

                const Center(
                  child: Text("This is the Info Tab"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget profilePage() {
    return const Center(
      child: Text(
        "Profile Screen",
        style: TextStyle(fontSize: 22),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    List pages = [
      homePage(),
      profilePage(),
    ];

    return Scaffold(

      appBar: AppBar(
        title: const Text("Flutter Advanced UI"),
      ),

      drawer: Drawer(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 20),
              child: const Column(
                children: [

                  CircleAvatar(
                    radius: 30,
                    child: Icon(Icons.person, size: 35),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Welcome User",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),

            const Divider(),

            const ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
            ),
          ],
        ),
      ),

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}