import 'package:flutter/material.dart';

void main() {
  runApp(MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue, // Blue theme
        fontFamily: 'Roboto',
      ),
      home: WelcomeScreen(),
      routes: {
        '/profile': (context) => ProfileScreen(),
        '/about': (context) => AboutScreen(),
      },
    );
  }
}

// -------------------------------------------------------------
// 🌸 Welcome Screen
// -------------------------------------------------------------
class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade200, Colors.blue.shade800],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome to My Profile',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/profile');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  padding:
                      EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('View Profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// 👤 Profile Screen
// -------------------------------------------------------------
class ProfileScreen extends StatelessWidget {
  // ✅ Use your own image in assets folder
  final String profileImage = 'image picker';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Profile')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/about');
        },
        child: Icon(Icons.info_outline),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // ✅ Profile image from assets
            CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage(profileImage),
              backgroundColor: Colors.blue.shade100,
            ),
            SizedBox(height: 16),
            Text(
              'Zeeshan Karim',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              'Flutter Developer',
              style: TextStyle(fontSize: 18, color: Colors.blue),
            ),
            SizedBox(height: 10),
            Text(
              'A passionate Flutter learner who loves building beautiful and functional apps.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Card(
              margin: EdgeInsets.symmetric(vertical: 10),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: const [
                    InfoCard(icon: Icons.email, text: 'zeesk4208@gmail.com'),
                    InfoCard(icon: Icons.phone, text: '+92 3102549031'),
                    InfoCard(icon: Icons.location_on, text: 'Gilgit, Pakistan'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                IconButton(onPressed: null, icon: Icon(Icons.link)),
                IconButton(onPressed: null, icon: Icon(Icons.code)),
                IconButton(onPressed: null, icon: Icon(Icons.alternate_email)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------
// 📇 InfoCard Widget
// -------------------------------------------------------------
class InfoCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoCard({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue),
          SizedBox(width: 10),
          Text(text, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

// -------------------------------------------------------------
// 📘 About Me Screen
// -------------------------------------------------------------
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Me'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text('Education',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('BS Computer Science, Karakoram International University'),
          SizedBox(height: 20),
          Text('Skills',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 8,
            children: const [
              Chip(label: Text('Flutter')),
              Chip(label: Text('Dart')),
              Chip(label: Text('UI/UX Design')),
              Chip(label: Text('GitHub')),
              Chip(label: Text('Go High Level')),
            ],
          ),
          SizedBox(height: 20),
          Text('Hobbies',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(
              'Watching dramas, learning new technologies, exploring nature, and designing.'),
        ],
      ),
    );
  }
}
