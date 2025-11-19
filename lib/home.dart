import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'calenderevents.dart';
import 'upload_image_screen.dart';
import 'DepartmentScreen.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  int _selectedIndex = 2; // Set "Events" as the default selected tab

  Future<bool> _authenticateUser(BuildContext context) async {
    bool isAuthenticated = false;
    await showDialog(
      context: context,
      builder: (context) {
        String password = '';
        return AlertDialog(
          title: const Text("Admin Authentication"),
          content: TextField(
            obscureText: true,
            decoration: const InputDecoration(
              hintText: "Enter Admin Password",
            ),
            onChanged: (value) {
              password = value;
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                if (password == "admin123") {
                  isAuthenticated = true;
                  Navigator.pop(context);
                }
              },
              child: const Text("Submit"),
            ),
          ],
        );
      },
    );
    return isAuthenticated;
  }

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      "Sports",
      "Music",
      "Dance",
      "Theatre",
      "Literature",
      "Educational",
      "All"
    ];

    final List<String> categoryImages = [
      'assets/images/sports.png',
      'assets/images/music.png',
      'assets/images/dance.png',
      'assets/images/theatre.png',
      'assets/images/literature.png',
      'assets/images/educational.png',
      'assets/images/all.png'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Events for the Day"),
        backgroundColor: Colors.indigo,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome Christite!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              height: 200,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/images/event1.jpg'),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.5,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return CategoryBlock(
                    category: categories[index],
                    imagePath: categoryImages[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          bool isAuthenticated = await _authenticateUser(context);
          if (isAuthenticated) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => UploadImageScreen()),
            );
          }
        },
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.camera_alt),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blueAccent,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const VenueScreen()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DepartmentScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on),
            label: "Venue",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: "Department",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: "Events",
          ),
        ],
      ),
    );
  }
}

class CategoryBlock extends StatelessWidget {
  final String category;
  final String imagePath;

  const CategoryBlock({super.key, required this.category, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CalendarEventsScreen(category: category),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            category,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}

class VenueScreen extends StatelessWidget {
  const VenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Venue")),
      body: const Center(child: Text("Venue details will be shown here.")),
    );
  }
}
