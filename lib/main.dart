import 'package:flutter/material.dart';

void main() {
  runApp(const FFMaxApp());
}

const red = Color(0xFFFF3030);
const bg = Color(0xFF101010);
const panel = Color(0xFF202020);

class FFMaxApp extends StatelessWidget {
  const FFMaxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FF MAX HEADSHOT PRO',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(primary: red),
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
  int tab = 0;
  String game = 'Free Fire';

  final names = [
    'General',
    'Red Dot',
    '2x Scope',
    '4x Scope',
    'Sniper Scope',
    'Free Look',
  ];

  final values = [95.0, 90.0, 85.0, 80.0, 55.0, 75.0];

  @override
  Widget build(BuildContext context) {
    final pages = [
      home(),
      settings(),
      training(),
      premium(),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text(
          'FF MAX HEADSHOT PRO',
          style: TextStyle(
            color: red,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: red.withOpacity(.25),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune),
            label: 'Settings',
          ),
          NavigationDestination(
            icon: Icon(Icons.track_changes),
            label: 'Training',
          ),
          NavigationDestination(
            icon: Icon(Icons.workspace_premium),
            label: 'Premium',
          ),
        ],
      ),
    );
  }

  Widget home() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'WELCOME PLAYER!',
          style: TextStyle(
            fontSize: 25,
            color: red,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text('Your sensitivity and aim training companion.'),
        const SizedBox(height: 22),
        card(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('SELECT YOUR GAME',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: game,
                dropdownColor: panel,
                items: ['Free Fire', 'Free Fire MAX']
                    .map((v) => DropdownMenuItem(
                          value: v,
                          child: Text(v),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => game = v!),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        card(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.sports_esports, color: red, size: 35),
              SizedBox(height: 10),
              Text('HEADSHOT TRAINING',
                  style: TextStyle(fontSize: 19)),
              Text('Practice aim control and improve accuracy.'),
            ],
          ),
        ),
        const SizedBox(height: 14),
        card(
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.phone_android, color: red, size: 35),
              SizedBox(height: 10),
              Text('DEVICE GUIDE', style: TextStyle(fontSize: 19)),
              Text('Explore DPI and HUD setup guidance.'),
            ],
          ),
        ),
      ],
    );
  }

  Widget settings() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('SENSITIVITY SETTINGS',
            style: TextStyle(
              color: red,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            )),
        const SizedBox(height: 8),
        const Text('Starting-point suggestions. Adjust in-game to test.'),
        const SizedBox(height: 15),
        for (int i = 0; i < names.length; i++)
          card(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(names[i]),
                    Text(values[i].round().toString(),
                        style: const TextStyle(color: red)),
                  ],
                ),
                Slider(
                  value: values[i],
                  min: 0,
                  max: 200,
                  activeColor: red,
                  onChanged: (v) => setState(() => values[i] = v),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget training() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('AIM TRAINING',
            style: TextStyle(
              color: red,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            )),
        const SizedBox(height: 15),
        trainingCard('01', 'Target Tracking',
            'Practice following moving targets.'),
        trainingCard('02', 'Drag Control',
            'Practice smooth upward finger movement.'),
        trainingCard('03', 'Reaction Practice',
            'Improve your reaction and target focus.'),
        trainingCard('04', 'Accuracy Practice',
            'Practice controlled and consistent aiming.'),
      ],
    );
  }

  Widget trainingCard(String number, String title, String desc) {
    return card(
      ListTile(
        leading: CircleAvatar(
          backgroundColor: red,
          child: Text(number,
              style: const TextStyle(color: Colors.white)),
        ),
        title: Text(title),
        subtitle: Text(desc),
      ),
    );
  }

  Widget premium() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('PREMIUM MEMBERSHIP',
            style: TextStyle(
              color: red,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            )),
        const SizedBox(height: 15),
        plan('FREE', 'RM 0 / ৳0'),
        plan('MONTHLY PREMIUM', 'RM 10 / ৳300'),
        plan('3 MONTH PREMIUM', 'RM 25 / ৳750'),
        plan('YEARLY VIP', 'RM 80 / ৳2,400'),
        const SizedBox(height: 15),
        const Text(
          'Demo plans only. Real subscriptions and payments are not connected yet.',
          style: TextStyle(color: Colors.orange),
        ),
      ],
    );
  }

  Widget plan(String title, String price) {
    return card(
      ListTile(
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(price),
        trailing: const Icon(Icons.lock_outline, color: red),
      ),
    );
  }

  Widget card(Widget child) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: red.withOpacity(.25)),
      ),
      child: child,
    );
  }
}
