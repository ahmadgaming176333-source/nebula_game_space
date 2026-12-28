import 'package:flutter/material.dart';

void main() => runApp(const NebulaApp());

const bg = Color(0xFF080B13);
const panel = Color(0xFF121827);
const cyan = Color(0xFF39D8FF);
const purple = Color(0xFF8B6CFF);

class NebulaApp extends StatelessWidget {
  const NebulaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NEBULA GAME SPACE',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(primary: cyan, secondary: purple),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [
    HomePage(),
    LibraryPage(),
    ToolsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF0D1320),
        indicatorColor: cyan.withOpacity(.16),
        selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.sports_esports_rounded), label: 'Library'),
          NavigationDestination(icon: Icon(Icons.tune_rounded), label: 'Tools'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(children: [
          Container(
            height: 42, width: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(colors: [cyan, purple]),
            ),
            child: const Icon(Icons.blur_on_rounded, color: bg, size: 28),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('NEBULA', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: 2.4)),
            Text('GAME SPACE', style: TextStyle(color: cyan, fontSize: 10, letterSpacing: 3, fontWeight: FontWeight.bold)),
          ])),
          IconButton(onPressed: () => _notice(context, 'Settings are coming in a future update.'), icon: const Icon(Icons.settings_outlined)),
        ]),
        const SizedBox(height: 28),
        const Text('YOUR GAMING\\nUNIVERSE', style: TextStyle(fontSize: 31, height: 1.05, fontWeight: FontWeight.w900, letterSpacing: 1)),
        const SizedBox(height: 10),
        Text('One place for your games, setup and sessions.', style: TextStyle(color: Colors.white.withOpacity(.58), fontSize: 13)),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF1D3150), Color(0xFF17152F), Color(0xFF111827)]),
            border: Border.all(color: cyan.withOpacity(.35)),
            boxShadow: [BoxShadow(color: cyan.withOpacity(.08), blurRadius: 28, spreadRadius: 2)],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [
              Icon(Icons.bolt, color: cyan),
              SizedBox(width: 7),
              Text('COMMAND CENTER', style: TextStyle(color: cyan, fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 11)),
            ]),
            const SizedBox(height: 16),
            const Text('READY PLAYER?', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
            const SizedBox(height: 6),
            Text('Your next session starts here.', style: TextStyle(color: Colors.white.withOpacity(.65))),
            const SizedBox(height: 18),
            SizedBox(width: double.infinity, child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: cyan, foregroundColor: bg, padding: const EdgeInsets.symmetric(vertical: 14)),
              onPressed: () => _notice(context, 'Open Library and choose a game to manage your gaming shortcuts.'),
              icon: const Icon(Icons.rocket_launch_rounded), label: const Text('EXPLORE GAME LIBRARY', style: TextStyle(fontWeight: FontWeight.w900)),
            )),
          ]),
        ),
        const SizedBox(height: 24),
        const SectionTitle('QUICK TOOLS', 'Your gaming essentials'),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.45,
          children: const [
            ToolTile(icon: Icons.speed_rounded, title: 'Setup Guide', subtitle: 'Tune your settings', color: cyan),
            ToolTile(icon: Icons.wifi_rounded, title: 'Network Check', subtitle: 'Connection tips', color: purple),
            ToolTile(icon: Icons.dashboard_customize_rounded, title: 'HUD Profiles', subtitle: 'Save layouts', color: Color(0xFFFFB454)),
            ToolTile(icon: Icons.history_rounded, title: 'Session Log', subtitle: 'Track your play', color: Color(0xFF68E6A8)),
          ],
        ),
        const SizedBox(height: 22),
        const SectionTitle('GOOD TO KNOW', 'Honest tools, no fake boosts'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white10)),
          child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.verified_user_outlined, color: cyan),
            SizedBox(width: 12),
            Expanded(child: Text('Nebula organizes your gaming setup and offers guides. It does not claim to unlock FPS, change system performance or modify other games.', style: TextStyle(color: Colors.white70, height: 1.45, fontSize: 12))),
          ]),
        ),
      ],
    );
  }
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const PageHeading('GAME LIBRARY', 'Keep your favorites close.'),
      const SizedBox(height: 22),
      GameCard(title: 'Garena Free Fire', subtitle: 'Battle Royale • Your game hub', icon: Icons.local_fire_department_rounded, color: const Color(0xFFFF9B43), onTap: () => _notice(context, 'Free Fire hub selected. Add your installed game from your device launcher.')),
      const SizedBox(height: 12),
      GameCard(title: 'Add another game', subtitle: 'More games can be added later', icon: Icons.add_rounded, color: cyan, onTap: () => _notice(context, 'Game import is planned for a future version.')),
      const SizedBox(height: 20),
      const Text('Note: This library is an organizer. It does not install games or access private game data.', style: TextStyle(color: Colors.white54, height: 1.5, fontSize: 12)),
    ],
  );
}

class ToolsPage extends StatefulWidget {
  const ToolsPage({super.key});
  @override
  State<ToolsPage> createState() => _ToolsPageState();
}
class _ToolsPageState extends State<ToolsPage> {
  String preset = 'Balanced';
  final List<String> saved = [];
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const PageHeading('GAMING TOOLS', 'Build a setup that feels right.'),
      const SizedBox(height: 22),
      const Text('SESSION PRESET', style: TextStyle(color: cyan, fontWeight: FontWeight.bold, letterSpacing: 1.4, fontSize: 11)),
      const SizedBox(height: 10),
      ...['Saver', 'Balanced', 'Focus'].map((v) => RadioListTile<String>(
        value: v, groupValue: preset, activeColor: cyan, tileColor: panel,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text(v, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(v == 'Saver' ? 'A reminder to keep sessions light' : v == 'Focus' ? 'A reminder to reduce distractions' : 'A general-purpose session checklist'),
        onChanged: (x) => setState(() => preset = x!),
      )),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15)),
        child: const Text('These are in-app session presets only. Android does not allow this app to force CPU/GPU speed, change touch sampling, or bypass game limits.', style: TextStyle(color: Colors.white60, fontSize: 12, height: 1.5)),
      ),
      const SizedBox(height: 24),
      const Text('SENSITIVITY NOTES', style: TextStyle(color: cyan, fontWeight: FontWeight.bold, letterSpacing: 1.4, fontSize: 11)),
      const SizedBox(height: 10),
      TextField(
        minLines: 3, maxLines: 5,
        decoration: InputDecoration(
          hintText: 'Write your own sensitivity or HUD notes...',
          filled: true, fillColor: panel,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        ),
      ),
      const SizedBox(height: 12),
      FilledButton(onPressed: () => _notice(context, 'Your notes can be copied and saved manually for now.'), child: const Text('SAVE NOTES (COMING SOON)')),
    ],
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const PageHeading('PLAYER PROFILE', 'Your personal gaming space.'),
      const SizedBox(height: 28),
      Center(child: Container(
        height: 94, width: 94,
        decoration: BoxDecoration(shape: BoxShape.circle, gradient: const LinearGradient(colors: [cyan, purple]), boxShadow: [BoxShadow(color: purple.withOpacity(.25), blurRadius: 24)]),
        child: const Icon(Icons.person_rounded, color: bg, size: 54),
      )),
      const SizedBox(height: 14),
      const Center(child: Text('NEBULA PLAYER', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, letterSpacing: 1.5))),
      const Center(child: Text('Level up your own way', style: TextStyle(color: Colors.white54))),
      const SizedBox(height: 28),
      const InfoRow(icon: Icons.shield_outlined, title: 'Fair play', detail: 'No cheats, macros or game modification'),
      const InfoRow(icon: Icons.privacy_tip_outlined, title: 'Privacy first', detail: 'No account sign-in required'),
      const InfoRow(icon: Icons.info_outline, title: 'Version', detail: 'Nebula Game Space 1.0.0'),
    ],
  );
}

class SectionTitle extends StatelessWidget {
  final String title, subtitle;
  const SectionTitle(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
    const SizedBox(height: 3),
    Text(subtitle, style: TextStyle(color: Colors.white.withOpacity(.48), fontSize: 11)),
  ]);
}
class PageHeading extends StatelessWidget {
  final String title, subtitle;
  const PageHeading(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const SizedBox(height: 8),
    Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900, letterSpacing: 1)),
    const SizedBox(height: 6),
    Text(subtitle, style: const TextStyle(color: Colors.white54)),
  ]);
}
class ToolTile extends StatelessWidget {
  final IconData icon; final String title, subtitle; final Color color;
  const ToolTile({super.key, required this.icon, required this.title, required this.subtitle, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withOpacity(.22))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: color, size: 24), const SizedBox(height: 9),
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 10)),
    ]),
  );
}
class GameCard extends StatelessWidget {
  final String title, subtitle; final IconData icon; final Color color; final VoidCallback onTap;
  const GameCard({super.key, required this.title, required this.subtitle, required this.icon, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap, borderRadius: BorderRadius.circular(18),
    child: Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: color.withOpacity(.3))),
      child: Row(children: [
        Container(width: 52, height: 52, decoration: BoxDecoration(color: color.withOpacity(.15), borderRadius: BorderRadius.circular(15)), child: Icon(icon, color: color, size: 29)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ])),
        const Icon(Icons.chevron_right_rounded, color: Colors.white54),
      ]),
    ),
  );
}
class InfoRow extends StatelessWidget {
  final IconData icon; final String title, detail;
  const InfoRow({super.key, required this.icon, required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero, leading: Icon(icon, color: cyan),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
    subtitle: Text(detail, style: const TextStyle(color: Colors.white54, fontSize: 12)),
  );
}
void _notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message), behavior: SnackBarBehavior.floating));
}
