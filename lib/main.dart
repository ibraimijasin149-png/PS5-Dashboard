import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const PS5DashboardApp());
}

class PS5DashboardApp extends StatelessWidget {
  const PS5DashboardApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'PS5 Dashboard',
    theme: ThemeData(brightness: Brightness.light, scaffoldBackgroundColor: const Color(0xFFF4F0E8), useMaterial3: true, fontFamily: 'Roboto'),
    home: const DashboardPage(),
  );
}

class Game {
  final String title, subtitle, initials;
  final List<Color> colors;
  final String? image;
  const Game(this.title, this.subtitle, this.colors, this.initials, {this.image});
}

const games = <Game>[
  Game('GRAN TURISMO 7', 'THE REAL DRIVING SIMULATOR', [Color(0xFF101C37), Color(0xFF286A9B), Color(0xFFB92E35)], 'GT7', image: 'https://www.pcrichard.com/dw/image/v2/BFXM_PRD/on/demandware.static/-/Sites-pcrichard-master-product-catalog/default/dwfe856908/images/hires/Z_711719541127.jpg?sh=800&sm=fit&sw=800'),
  Game('FORZA HORIZON 6', 'JAPAN • HORIZON FESTIVAL', [Color(0xFFEF6B43), Color(0xFFE9B45A), Color(0xFF375C76)], 'FH6', image: 'https://www.infobae.com/resizer/v2/A4LFJESG3BADNNZMF273TJGZZM.jpeg?auth=3191914664d901514eebb5d1ab6ddb64e460247a4c989b1820f0c7406d85fc1a&height=1200&quality=85&smart=true&width=1200'),
  Game('THE CREW MOTORFEST', 'DRIVE THE FESTIVAL', [Color(0xFF04A7B7), Color(0xFF38C68D), Color(0xFFFF963F)], 'TCM', image: 'https://images.everyeye.it/img-notizie/the-crew-motorfest-racing-open-world-ubisoft-non-segreti-video-4k-v3-654780-1200x1200.webp'),
];

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selected = 0;
  Game get game => games[selected];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 650;
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [
          Color.lerp(const Color(0xFFF4F0E8), game.colors.first, .13)!,
          const Color(0xFFF8F6F1),
          Color.lerp(const Color(0xFFE9E4DA), game.colors.last, .12)!,
        ])),
        child: SafeArea(child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(wide ? 34 : 20, 18, wide ? 34 : 20, 30),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _topBar(), const SizedBox(height: 26), _eyebrow('IL TUO SECONDO DISPLAY'), const SizedBox(height: 8),
            Text('La tua\nPlayStation.', style: TextStyle(fontSize: wide ? 54 : 42, height: .98, letterSpacing: -2.2, fontWeight: FontWeight.w800, color: const Color(0xFF171923))),
            const SizedBox(height: 22), _heroCard(wide), const SizedBox(height: 26),
            Row(children: [const Expanded(child: Text('I TUOI GIOCHI', style: TextStyle(letterSpacing: 2.2, fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF696A70)))), Text('${games.length} TITOLI', style: const TextStyle(fontSize: 10, letterSpacing: 1.5, color: Color(0xFF77777B)))]),
            const SizedBox(height: 12),
            SizedBox(height: 126, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: games.length, separatorBuilder: (_, __) => const SizedBox(width: 12), itemBuilder: (context, i) => _gameTile(i))),
            const SizedBox(height: 26), _sectionTitle('PANORAMICA', 'DATI DELLA SESSIONE'), const SizedBox(height: 12),
            GridView.count(crossAxisCount: wide ? 4 : 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: wide ? 1.65 : 1.48,
              children: [_metric('FPS', '—', 'NON DISPONIBILE', Icons.speed_rounded), _metric('RETE', '—', 'IN ATTESA DI DATI', Icons.wifi_rounded), _metric('TROFEI', '—', 'COLLEGA PSN', Icons.emoji_events_outlined), _metric('TEMPO', '—', 'SESSIONE NON RILEVATA', Icons.schedule_rounded)]),
            const SizedBox(height: 18), _connectionCard(), const SizedBox(height: 20),
            Center(child: Text('PS5 DASHBOARD  •  CONCEPT 01', style: TextStyle(color: Colors.black.withOpacity(.42), fontSize: 9, letterSpacing: 2))),
          ]),
        )),
      ),
    );
  }

  Widget _topBar() => Row(children: [
    Container(width: 44, height: 44, decoration: BoxDecoration(color: const Color(0xFF11131B), borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: game.colors.first.withOpacity(.24), blurRadius: 18, offset: const Offset(0, 7))]), child: const Center(child: Text('PS', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -2)))),
    const SizedBox(width: 11),
    const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('PLAYSTATION', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 2.1)), Text('DASHBOARD', style: TextStyle(fontSize: 9, color: Color(0xFF74747B), letterSpacing: 2.4))]),
    const Spacer(),
    Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9), decoration: BoxDecoration(color: Colors.white.withOpacity(.72), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white)), child: const Row(children: [Icon(Icons.circle, color: Color(0xFFB8A98D), size: 8), SizedBox(width: 7), Text('NON CONNESSA', style: TextStyle(fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.w700))])),
  ]);

  Widget _eyebrow(String text) => Text(text, style: const TextStyle(color: Color(0xFF77747A), fontSize: 10, letterSpacing: 2.5, fontWeight: FontWeight.w800));

  Widget _heroCard(bool wide) => Container(width: double.infinity, padding: const EdgeInsets.all(18), decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [game.colors.first, game.colors[1], game.colors.last]), boxShadow: [BoxShadow(color: game.colors.first.withOpacity(.23), blurRadius: 28, offset: const Offset(0, 14))]),
    child: Stack(children: [
      Positioned(right: -16, top: -32, child: Text(game.initials, style: TextStyle(fontSize: wide ? 150 : 120, fontWeight: FontWeight.w900, letterSpacing: -12, color: Colors.white.withOpacity(.12)))),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [_pill('GIOCO SELEZIONATO'), const Spacer(), const Icon(Icons.sports_esports_rounded, color: Colors.white70, size: 19)]),
        const SizedBox(height: 28), Text(game.title, style: TextStyle(color: Colors.white, fontSize: wide ? 27 : 22, fontWeight: FontWeight.w900, letterSpacing: -.6)),
        const SizedBox(height: 5), Text(game.subtitle, style: const TextStyle(color: Colors.white70, fontSize: 9, letterSpacing: 1.8)),
        const SizedBox(height: 22), const Row(children: [Icon(Icons.link_off_rounded, color: Colors.white70, size: 14), SizedBox(width: 7), Text('IN ATTESA DEL COLLEGAMENTO PS5', style: TextStyle(color: Colors.white70, fontSize: 9, letterSpacing: 1.1, fontWeight: FontWeight.w700))]),
      ]),
    ]),
  );

  Widget _pill(String text) => Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(.18), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withOpacity(.25))), child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 8, letterSpacing: 1.2, fontWeight: FontWeight.w800)));

  Widget _gameTile(int i) {
    final g = games[i]; final active = selected == i;
    return GestureDetector(onTap: () => setState(() => selected = i), child: AnimatedContainer(duration: const Duration(milliseconds: 220), width: 220, decoration: BoxDecoration(borderRadius: BorderRadius.circular(17), border: Border.all(color: active ? const Color(0xFF242633) : Colors.white, width: active ? 2 : 1), boxShadow: [if (active) BoxShadow(color: g.colors.first.withOpacity(.18), blurRadius: 14, offset: const Offset(0, 5))]), clipBehavior: Clip.antiAlias,
      child: Stack(fit: StackFit.expand, children: [
        if (g.image != null) Image.network(g.image!, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _artGradient(g)) else _artGradient(g),
        DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black.withOpacity(.03), Colors.black.withOpacity(.75)]))),
        Positioned(left: 12, right: 12, bottom: 11, child: Text(g.title, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: .5))),
      ])));
  }

  Widget _artGradient(Game g) => Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: g.colors)), child: Center(child: Text(g.initials, style: TextStyle(color: Colors.white.withOpacity(.8), fontSize: 44, fontWeight: FontWeight.w900, letterSpacing: -3))));

  Widget _sectionTitle(String title, String subtitle) => Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: -.4)), const Spacer(), Text(subtitle, style: const TextStyle(fontSize: 8, letterSpacing: 1.3, color: Color(0xFF77747A)))]);

  Widget _metric(String label, String value, String foot, IconData icon) => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white.withOpacity(.78), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white, width: 1.2), boxShadow: [BoxShadow(color: Colors.black.withOpacity(.035), blurRadius: 14, offset: const Offset(0, 5))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Text(label, style: const TextStyle(fontSize: 9, letterSpacing: 1.6, fontWeight: FontWeight.w800, color: Color(0xFF77747A))), const Spacer(), Icon(icon, size: 16, color: game.colors.first)]),
      const Spacer(), Text(value, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800, letterSpacing: -1)),
      Text(foot, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 7, letterSpacing: .8, color: Color(0xFF89878A))),
    ]));

  Widget _connectionCard() => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF171923), borderRadius: BorderRadius.circular(18)),
    child: Row(children: [
      const Icon(Icons.sports_esports_rounded, color: Colors.white, size: 22), const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('COLLEGAMENTO REMOTE PLAY', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.1)),
        SizedBox(height: 4), Text('La connessione PS5 verrà configurata nel prossimo passaggio.', style: TextStyle(color: Colors.white60, fontSize: 10)),
      ])),
      const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white54, size: 13),
    ]));
}
