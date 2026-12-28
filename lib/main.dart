
import 'package:flutter/material.dart';

void main() {
  runApp(const MokiliVibesApp());
}

class MokiliVibesApp extends StatelessWidget {
  const MokiliVibesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mokili Vibes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  final List<Widget> _pages = const [
    AccueilPage(),
    VibesPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: Colors.deepOrange,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: 'Vibes'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('🌍', style: TextStyle(fontSize: 70)),
            SizedBox(height: 16),
            Text('Mokili Vibes', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('La vibe du monde, depuis le Congo'),
          ],
        ),
      ),
    );
  }
}

class VibesPage extends StatelessWidget {
  const VibesPage({super.key});
  @override
  Widget build(BuildContext context) {
    final vibes = ['Ndombolo Vibe', 'Amapiano Vibe', 'Rumbe Vibe', 'Afro Vibe'];
    return Scaffold(
      appBar: AppBar(title: const Text('Vibes')),
      body: ListView.builder(
        itemCount: vibes.length,
        itemBuilder: (context, i) {
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.play_arrow)),
            title: Text(vibes[i]),
            subtitle: const Text('Mokili Vibes • 3:24'),
            trailing: const Icon(Icons.favorite_border),
          );
        },
      ),
    );
  }
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
            SizedBox(height: 16),
            Text('Bienvenue sur Mokili Vibes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Lubumbashi • Congo'),
          ],
        ),
      ),
    );
  }
}
