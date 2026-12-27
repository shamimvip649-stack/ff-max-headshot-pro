import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() => runApp(const FFMaxApp());

const red = Color(0xFFFF3030);
const bg = Color(0xFF101010);
const panel = Color(0xFF202020);

class FFMaxApp extends StatelessWidget {
  const FFMaxApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'FF MAX HEADSHOT PRO',
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: bg,
          colorScheme: const ColorScheme.dark(primary: red),
        ),
        home: const HomePage(),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String game = 'Free Fire';
  final names = ['General', 'Red Dot', '2x Scope', '4x Scope', 'Sniper Scope', 'Free Look'];
  final values = [95.0, 90.0, 85.0, 80.0, 55.0, 75.0];

  void openPage(Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [home(), settings(), const AimTrainingPage(), premium()];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: Row(mainAxisSize: MainAxisSize.min, children: [
          Image.asset('shamim_vip_app_icon.png', width: 34, height: 34),
          const SizedBox(width: 9),
          const Flexible(child: Text('FF MAX HEADSHOT PRO',
              style: TextStyle(color: red, fontWeight: FontWeight.bold, fontSize: 16))),
        ]),
        centerTitle: true,
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: red.withOpacity(.25),
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.tune), label: 'Settings'),
          NavigationDestination(icon: Icon(Icons.track_changes), label: 'Training'),
          NavigationDestination(icon: Icon(Icons.workspace_premium), label: 'Premium'),
        ],
      ),
    );
  }

  Widget home() => ListView(padding: const EdgeInsets.all(16), children: [
        Center(child: Column(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset('shamim_vip_app_logo.png', width: 190, height: 190, fit: BoxFit.contain),
          ),
          const SizedBox(height: 10),
          const Text('FF MAX HEADSHOT PRO', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, color: red, fontWeight: FontWeight.w900, letterSpacing: 1)),
          const SizedBox(height: 5),
          const Text('SHAMIM VIP', style: TextStyle(color: Colors.white70, letterSpacing: 3)),
        ])),
        const SizedBox(height: 24),
        const Text('WELCOME PLAYER!', style: TextStyle(fontSize: 25, color: red, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Your sensitivity and aim training companion.'),
        const SizedBox(height: 22),
        card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('SELECT YOUR GAME', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: game, dropdownColor: panel,
            items: ['Free Fire', 'Free Fire MAX'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
            onChanged: (v) { if (v != null) setState(() => game = v); },
          ),
        ])),
        const SizedBox(height: 14),
        InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () => openPage(const AimTrainingPage()),
          child: card(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.sports_esports, color: red, size: 35), SizedBox(height: 10),
            Text('HEADSHOT TRAINING', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            Text('Tap here to start a 30-second aim and accuracy practice.'),
            SizedBox(height: 8),
            Row(children: [Text('START TRAINING', style: TextStyle(color: red, fontWeight: FontWeight.bold)), Spacer(), Icon(Icons.arrow_forward, color: red)]),
          ])),
        ),
        const SizedBox(height: 6),
        InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () => openPage(const DeviceGuidePage()),
          child: card(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.phone_android, color: red, size: 35), SizedBox(height: 10),
            Text('DEVICE GUIDE', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            Text('Open DPI, sensitivity and HUD setup guidance.'),
            SizedBox(height: 8),
            Row(children: [Text('OPEN DEVICE GUIDE', style: TextStyle(color: red, fontWeight: FontWeight.bold)), Spacer(), Icon(Icons.arrow_forward, color: red)]),
          ])),
        ),
      ]);

  Widget settings() => ListView(padding: const EdgeInsets.all(16), children: [
        const Text('SENSITIVITY SETTINGS', style: TextStyle(color: red, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Starting-point suggestions. Adjust in-game to test.'),
        const SizedBox(height: 15),
        for (int i = 0; i < names.length; i++)
          card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(names[i]), Text(values[i].round().toString(), style: const TextStyle(color: red)),
            ]),
            Slider(value: values[i], min: 0, max: 200, activeColor: red,
                onChanged: (v) => setState(() => values[i] = v)),
          ])),
      ]);

  Widget premium() => ListView(padding: const EdgeInsets.all(16), children: [
        const Text('PREMIUM MEMBERSHIP', style: TextStyle(color: red, fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 15),
        plan('FREE', 'RM 0 / ৳0'),
        plan('MONTHLY PREMIUM', 'RM 10 / ৳300'),
        plan('3 MONTH PREMIUM', 'RM 25 / ৳750'),
        plan('YEARLY VIP', 'RM 80 / ৳2,400'),
        const SizedBox(height: 15),
        const Text('Demo plans only. Real subscriptions and payments are not connected yet.',
            style: TextStyle(color: Colors.orange)),
      ]);

  Widget plan(String title, String price) => card(ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(price), trailing: const Icon(Icons.lock_outline, color: red),
      ));

  Widget card(Widget child) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: panel, borderRadius: BorderRadius.circular(15),
          border: Border.all(color: red.withOpacity(.25)),
        ),
        child: child,
      );
}

class AimTrainingPage extends StatefulWidget {
  const AimTrainingPage({super.key});
  @override
  State<AimTrainingPage> createState() => _AimTrainingPageState();
}

class _AimTrainingPageState extends State<AimTrainingPage> {
  final math.Random random = math.Random();
  Timer? timer;
  int secondsLeft = 30;
  int hits = 0;
  int attempts = 0;
  bool running = false;
  bool finished = false;
  double targetX = .5;
  double targetY = .5;
  DateTime targetShownAt = DateTime.now();
  int reactionTotalMs = 0;

  double get accuracy => attempts == 0 ? 0 : hits / attempts * 100;
  double get averageReaction => hits == 0 ? 0 : reactionTotalMs / hits;

  void start() {
    timer?.cancel();
    setState(() {
      secondsLeft = 30;
      hits = 0;
      attempts = 0;
      reactionTotalMs = 0;
      running = true;
      finished = false;
      moveTarget();
    });
    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (secondsLeft <= 1) {
        t.cancel();
        setState(() { secondsLeft = 0; running = false; finished = true; });
      } else {
        setState(() => secondsLeft--);
      }
    });
  }

  void moveTarget() {
    targetX = .08 + random.nextDouble() * .78;
    targetY = .08 + random.nextDouble() * .72;
    targetShownAt = DateTime.now();
  }

  void hitTarget() {
    if (!running) return;
    setState(() {
      attempts++;
      hits++;
      reactionTotalMs += DateTime.now().difference(targetShownAt).inMilliseconds;
      moveTarget();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('HEADSHOT TRAINING'), backgroundColor: bg),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Row(children: [
            _stat('TIME', '$secondsLeft s'),
            _stat('HITS', '$hits'),
            _stat('ACCURACY', '${accuracy.toStringAsFixed(0)}%'),
          ]),
          const SizedBox(height: 16),
          const Text('30-SECOND TARGET PRACTICE',
              style: TextStyle(color: red, fontWeight: FontWeight.bold, fontSize: 20)),
          const SizedBox(height: 8),
          const Text('Press START, then tap the red target as quickly and accurately as you can.'),
          const SizedBox(height: 14),
          Container(
            height: 340,
            decoration: BoxDecoration(color: const Color(0xFF191919), borderRadius: BorderRadius.circular(16),
                border: Border.all(color: red.withOpacity(.5))),
            child: LayoutBuilder(builder: (context, constraints) {
              final left = targetX * (constraints.maxWidth - 58);
              final top = targetY * (constraints.maxHeight - 58);
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (details) {
                  if (!running) return;
                  final p = details.localPosition;
                  final isHit = p.dx >= left && p.dx <= left + 58 && p.dy >= top && p.dy <= top + 58;
                  setState(() {
                    attempts++;
                    if (isHit) {
                      hits++;
                      reactionTotalMs += DateTime.now().difference(targetShownAt).inMilliseconds;
                    }
                    moveTarget();
                  });
                },
                child: Stack(children: [
                  const Center(child: Text('AIM PRACTICE AREA', style: TextStyle(color: Colors.white24, letterSpacing: 2))),
                  if (running)
                    Positioned(
                      left: left,
                      top: top,
                      child: Container(
                        width: 58, height: 58,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: red.withOpacity(.18),
                            border: Border.all(color: red, width: 3)),
                        child: const Icon(Icons.gps_fixed, color: red, size: 32),
                      ),
                    ),
                  if (!running)
                    Center(child: Text(finished ? 'PRACTICE COMPLETE' : 'READY TO PRACTICE',
                        style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold))),
                ]),
              );
            }),
          ),
          const SizedBox(height: 16),
          SizedBox(height: 50, child: ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: red, foregroundColor: Colors.white),
            onPressed: running ? null : start,
            child: Text(finished ? 'PRACTICE AGAIN' : 'START 30-SECOND PRACTICE'),
          )),
          if (finished) ...[
            const SizedBox(height: 18),
            _result('Hits', '$hits'),
            _result('Accuracy', '${accuracy.toStringAsFixed(1)}%'),
            _result('Average reaction', hits == 0 ? '—' : '${averageReaction.toStringAsFixed(0)} ms'),
          ],
        ]),
      );

  Widget _stat(String label, String value) => Expanded(child: Container(
        margin: const EdgeInsets.only(right: 6), padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(12)),
        child: Column(children: [
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
          const SizedBox(height: 5),
          Text(value, style: const TextStyle(color: red, fontWeight: FontWeight.bold, fontSize: 18)),
        ]),
      ));

  Widget _result(String label, String value) => ListTile(
        title: Text(label), trailing: Text(value, style: const TextStyle(color: red, fontWeight: FontWeight.bold)),
      );
}

class DeviceGuidePage extends StatelessWidget {
  const DeviceGuidePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('DEVICE GUIDE'), backgroundColor: bg),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          const Text('DPI & HUD SETUP GUIDE',
              style: TextStyle(color: red, fontWeight: FontWeight.bold, fontSize: 22)),
          const SizedBox(height: 8),
          const Text('These are safe starting points, not guaranteed best settings. Phone models and game updates can change results.'),
          _section('1. DPI / Display size',
              'Start with your phone default DPI. If you want to experiment, change only one step at a time using your phone settings. Write down the original value first and restore it if text or icons become too small. Do not use extreme DPI values.'),
          _section('2. HUD layout',
              'Keep the fire button where your thumb can reach it comfortably. Leave enough space between fire, scope, jump and crouch buttons to avoid accidental taps. Use the in-game HUD editor and test in Training mode.'),
          _section('3. Sensitivity setup',
              'Start with a moderate sensitivity. Adjust General and Red Dot first, then test 2x, 4x and Sniper separately. Increase or decrease in small steps instead of changing every slider at once.'),
          _section('4. Low-end phone',
              'Use smooth graphics if available, close background apps, keep enough free storage and avoid overheating. Prefer a simple HUD with reachable buttons.'),
          _section('5. Mid-range phone',
              'Begin with balanced graphics and a comfortable HUD. Test sensitivity for several minutes and make small changes based on control.'),
          _section('6. High-end phone',
              'Use a stable frame-rate option supported by your device. Keep touch controls comfortable and avoid changing DPI unless you understand how to restore the original setting.'),
          _section('7. Practice checklist',
              '• Test one change at a time\n• Practice in the in-game Training Ground\n• Keep a note of settings that feel comfortable\n• Never share your account password or install unknown config/APK files'),
          const SizedBox(height: 12),
          const Text('Note: This guide does not modify Free Fire settings automatically. Make changes only through your phone settings or the game HUD editor.',
              style: TextStyle(color: Colors.orange)),
        ]),
      );

  Widget _section(String title, String body) => Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14),
            border: Border.all(color: red.withOpacity(.25))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: red, fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(body, style: const TextStyle(height: 1.45)),
        ]),
      );
}
