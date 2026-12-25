import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const FFMaxApp());
}

const red = Color(0xFFFF3030);
const bg = Color(0xFF101010);
const panel = Color(0xFF202020);

class FFMaxApp extends StatelessWidget {
  const FFMaxApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'FF MAX HEADSHOT PRO',
    theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: red)),
    home: const AuthGate(),
  );
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) => StreamBuilder<User?>(
    stream: FirebaseAuth.instance.authStateChanges(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      return snapshot.data == null ? const LoginPage() : const HomePage();
    },
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool register = false, loading = false, hidePassword = true;
  String error = '';

  Future<void> submit() async {
    final e = email.text.trim().toLowerCase();
    final p = password.text;
    if (e.isEmpty || !e.contains('@') || p.length < 6 ||
        (register && name.text.trim().isEmpty)) {
      setState(() => error = 'নাম, সঠিক ইমেইল এবং কমপক্ষে ৬ অক্ষরের Password দিন।');
      return;
    }
    setState(() { loading = true; error = ''; });
    try {
      UserCredential credential;
      if (register) {
        credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: e, password: p);
        await credential.user!.updateDisplayName(name.text.trim());
        await FirebaseFirestore.instance.collection('users').doc(credential.user!.uid).set({
          'uid': credential.user!.uid,
          'name': name.text.trim(),
          'email': e,
          'createdAt': FieldValue.serverTimestamp(),
          'status': 'active',
        });
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(email: e, password: p);
      }
    } on FirebaseAuthException catch (ex) {
      setState(() => error = ex.message ?? 'Authentication failed.');
    } catch (ex) {
      setState(() => error = 'সমস্যা হয়েছে: $ex');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() { name.dispose(); email.dispose(); password.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(24), child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset('shamim_vip_app_logo.png', width: 150, height: 150, fit: BoxFit.contain),
          const SizedBox(height: 16),
          const Text('FF MAX HEADSHOT PRO', style: TextStyle(color: red, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          if (register) ...[
            TextField(controller: name, decoration: const InputDecoration(labelText: 'আপনার নাম', border: OutlineInputBorder())),
            const SizedBox(height: 12),
          ],
          TextField(controller: email, keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: password, obscureText: hidePassword,
            decoration: InputDecoration(labelText: 'Password (কমপক্ষে ৬ অক্ষর)', border: const OutlineInputBorder(),
              suffixIcon: IconButton(icon: Icon(hidePassword ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => hidePassword = !hidePassword)))),
          const SizedBox(height: 12),
          if (error.isNotEmpty) Text(error, style: const TextStyle(color: Colors.red)),
          SizedBox(width: double.infinity, child: FilledButton(
            onPressed: loading ? null : submit,
            child: loading ? const CircularProgressIndicator() : Text(register ? 'CREATE ACCOUNT' : 'LOGIN'))),
          TextButton(onPressed: loading ? null : () => setState(() { register = !register; error = ''; }),
            child: Text(register ? 'আগে account আছে? Login' : 'নতুন account তৈরি করুন')),
          TextButton(onPressed: () async {
            if (email.text.trim().isNotEmpty) {
              try { await FirebaseAuth.instance.sendPasswordResetEmail(email: email.text.trim()); }
              catch (ex) { if (mounted) setState(() => error = ex.toString()); }
            } else { setState(() => error = 'আগে Email লিখুন।'); }
          }, child: const Text('Forgot Password?')),
        ]),
      ),
    )),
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

  @override
  Widget build(BuildContext context) {
    final pages = [home(), settings(), training(), premium()];
    return Scaffold(
      appBar: AppBar(backgroundColor: bg, title: Row(mainAxisSize: MainAxisSize.min, children: [
        Image.asset('shamim_vip_app_icon.png', width: 34, height: 34),
        const SizedBox(width: 9),
        const Flexible(child: Text('FF MAX HEADSHOT PRO', style: TextStyle(color: red, fontWeight: FontWeight.bold, fontSize: 16))),
      ]), centerTitle: true, actions: [
        IconButton(tooltip: 'Logout', onPressed: () => FirebaseAuth.instance.signOut(), icon: const Icon(Icons.logout))
      ]),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(backgroundColor: panel, indicatorColor: red.withOpacity(.25),
        selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.tune), label: 'Settings'),
          NavigationDestination(icon: Icon(Icons.track_changes), label: 'Training'),
          NavigationDestination(icon: Icon(Icons.workspace_premium), label: 'Premium'),
        ]),
    );
  }

  Widget home() => ListView(padding: const EdgeInsets.all(16), children: [
    Center(child: Column(children: [
      ClipRRect(borderRadius: BorderRadius.circular(18), child: Image.asset('shamim_vip_app_logo.png', width: 190, height: 190, fit: BoxFit.contain)),
      const SizedBox(height: 10),
      const Text('FF MAX HEADSHOT PRO', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, color: red, fontWeight: FontWeight.w900, letterSpacing: 1)),
      const SizedBox(height: 5), const Text('SHAMIM VIP', style: TextStyle(color: Colors.white70, letterSpacing: 3)),
    ])),
    const SizedBox(height: 24), const Text('WELCOME PLAYER!', style: TextStyle(fontSize: 25, color: red, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8), const Text('Your sensitivity and aim training companion.'),
    const SizedBox(height: 22),
    card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('SELECT YOUR GAME', style: TextStyle(fontWeight: FontWeight.bold)), const SizedBox(height: 12),
      DropdownButtonFormField<String>(value: game, dropdownColor: panel,
        items: ['Free Fire', 'Free Fire MAX'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) { if (v != null) setState(() => game = v); }),
    ])),
    const SizedBox(height: 14), card(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.sports_esports, color: red, size: 35), SizedBox(height: 10),
      Text('HEADSHOT TRAINING', style: TextStyle(fontSize: 19)), Text('Practice aim control and improve accuracy.'),
    ])),
    const SizedBox(height: 14), card(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(Icons.phone_android, color: red, size: 35), SizedBox(height: 10),
      Text('DEVICE GUIDE', style: TextStyle(fontSize: 19)), Text('Explore DPI and HUD setup guidance.'),
    ])),
  ]);

  Widget settings() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('SENSITIVITY SETTINGS', style: TextStyle(color: red, fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8), const Text('Starting-point suggestions. Adjust in-game to test.'),
    const SizedBox(height: 15),
    for (int i = 0; i < names.length; i++) card(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(names[i]), Text(values[i].round().toString(), style: const TextStyle(color: red)),
      ]),
      Slider(value: values[i], min: 0, max: 200, activeColor: red, onChanged: (v) => setState(() => values[i] = v)),
    ])),
  ]);

  Widget training() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('AIM TRAINING', style: TextStyle(color: red, fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 15),
    trainingCard('01', 'Target Tracking', 'Practice following moving targets.'),
    trainingCard('02', 'Drag Control', 'Practice smooth upward finger movement.'),
    trainingCard('03', 'Reaction Practice', 'Improve your reaction and target focus.'),
    trainingCard('04', 'Accuracy Practice', 'Practice controlled and consistent aiming.'),
  ]);

  Widget trainingCard(String number, String title, String desc) => card(ListTile(
    leading: CircleAvatar(backgroundColor: red, child: Text(number, style: const TextStyle(color: Colors.white))),
    title: Text(title), subtitle: Text(desc)));

  Widget premium() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('PREMIUM MEMBERSHIP', style: TextStyle(color: red, fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 15), plan('FREE', 'RM 0 / ৳0'), plan('MONTHLY PREMIUM', 'RM 10 / ৳300'),
    plan('3 MONTH PREMIUM', 'RM 25 / ৳750'), plan('YEARLY VIP', 'RM 80 / ৳2,400'),
    const SizedBox(height: 15), const Text('Demo plans only. Real subscriptions and payments are not connected yet.', style: TextStyle(color: Colors.orange)),
  ]);

  Widget plan(String title, String price) => card(ListTile(
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(price),
    trailing: const Icon(Icons.lock_outline, color: red)));

  Widget card(Widget child) => Container(
    margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15), border: Border.all(color: red.withOpacity(.25))),
    child: child);
}
