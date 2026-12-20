import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(FightHeroApp());
}

// ============ CONFIG - عدل من هنا بس ============
List<Map<String, dynamic>> HEROES = [
  {"name": "SHADOW", "ar": "شادو", "hp": 90, "speed": 95, "color": 0xFF7C3AED, "skill": "خطوة الظل", "desc": "بيختفي 3 ثواني"},
  {"name": "KENGO", "ar": "كينغو", "hp": 100, "speed": 82, "color": 0xFFEF4444, "skill": "تمزيق الظل", "desc": "بيمزق الظل بسيفه"},
  {"name": "LIMIN", "ar": "ليمين", "hp": 80, "speed": 88, "color": 0xFF06B6D4, "skill": "ضربة مركزة", "desc": "طلقة مضاعفة"},
  {"name": "LEO", "ar": "ليو", "hp": 100, "speed": 80, "color": 0xFF22C55E, "skill": "درع البطل", "desc": "درع 5 ثواني"},
  {"name": "NOOR", "ar": "نور", "hp": 85, "speed": 88, "color": 0xFFF59E0B, "skill": "نور الشفاء", "desc": "بترجع 30 دم"},
];

List<String> WEAPONS = ["Katana", "Kunai", "Shuriken", "Hero Bow"];
// ================================================

class FightHeroApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LobbyPage(),
    );
  }
}

class LobbyPage extends StatefulWidget {
  @override
  State<LobbyPage> createState() => LobbyState();
}

class LobbyState extends State<LobbyPage> {
  int selected = 0;
  int coins = 12450;
  int gems = 890;
  bool showShadowIntro = true;
  double shadowOpacity = 0.0;
  int shadowStep = 0;

  @override
  void initState() {
    super.initState();
    startShadowIntro();
  }

  void startShadowIntro() {
    // دخولية شادو: دخان -> يظهر في مكان -> يختفي -> يقف في النص
    Future.delayed(Duration(milliseconds: 300), () {
      if (mounted) setState(() { shadowStep = 1; });
    });
    Future.delayed(Duration(milliseconds: 800), () {
      if (mounted) setState(() { shadowStep = 2; });
    });
    Future.delayed(Duration(milliseconds: 1400), () {
      if (mounted) setState(() { shadowStep = 3; showShadowIntro = false; });
    });
  }

  Color heroColor() {
    return Color(HEROES[selected]["color"]);
  }

  Widget heroFigure(double size) {
    // الشخصية واقفة عادية، وشها لينا، مايلة سنة، سيف على الكتف
    return Container(
      width: size,
      height: size * 1.4,
      child: Stack(
        children: [
          // الظل الممزق وراه
          Positioned(
            bottom: 0,
            left: size * 0.1,
            child: Container(
              width: size * 0.8,
              height: 18,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          // الجسم
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // الراس + قناع
                Container(
                  width: size * 0.32,
                  height: size * 0.32,
                  decoration: BoxDecoration(
                    color: Color(0xFFE8C39E),
                    shape: BoxShape.circle,
                    border: Border.all(color: heroColor(), width: 3),
                  ),
                  child: Center(
                    child: Container(
                      width: size * 0.22,
                      height: size * 0.08,
                      color: Colors.black,
                    ),
                  ),
                ),
                SizedBox(height: 4),
                // الهودي المتقطع
                Container(
                  width: size * 0.55,
                  height: size * 0.55,
                  decoration: BoxDecoration(
                    color: heroColor(),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 6, bottom: 8,
                        child: Container(width: 20, height: 14, color: Colors.black26),
                      ),
                      Positioned(
                        left: 6, top: 10,
                        child: Container(width: 16, height: 10, color: Colors.black26),
                      ),
                      Center(
                        child: Text(
                          HEROES[selected]["name"][0],
                          style: TextStyle(fontSize: size * 0.25, fontWeight: FontWeight.w900, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 4),
                // الرجلين
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(width: size * 0.18, height: size * 0.25, color: Colors.black87),
                    SizedBox(width: 8),
                    Container(width: size * 0.18, height: size * 0.25, color: Colors.black87),
                  ],
                ),
              ],
            ),
          ),
          // السيف على الكتف
          Positioned(
            right: size * 0.05,
            top: size * 0.1,
            child: Transform.rotate(
              angle: 0.5,
              child: Container(width: 8, height: size * 0.9, color: Colors.grey[300]),
            ),
          ),
        ],
      ),
    );
  }

  Widget bottomButton(String label, bool active) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.red : Colors.white10,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(label, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var hero = HEROES[selected];
    return Scaffold(
      backgroundColor: Color(0xFF0B0B12),
      body: SafeArea(
        child: Row(
          children: [
            // الشمال: اللوبي الرئيسي
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  // فوق: الاسم والفلوس
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Text("FIGHT HERO", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                        SizedBox(width: 12),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20)),
                          child: Text("$coins  Coins  |  $gems  Gems", style: TextStyle(color: Colors.amber, fontSize: 12)),
                        ),
                      ],
                    ),
                  ),
                  // النص: الشخصية
                  Expanded(
                    child: Stack(
                      children: [
                        // دخان شادو في الاول
                        if (selected == 0 && shadowStep == 1)
                          Positioned(
                            left: 20, top: 40,
                            child: Container(
                              width: 90, height: 90,
                              decoration: BoxDecoration(color: Colors.purple.withOpacity(0.3), shape: BoxShape.circle),
                              child: Center(child: Text("SHADOW", style: TextStyle(color: Colors.white54, fontSize: 10))),
                            ),
                          ),
                        if (selected == 0 && shadowStep == 2)
                          Positioned(
                            right: 20, top: 80,
                            child: Container(
                              width: 90, height: 90,
                              decoration: BoxDecoration(color: Colors.purple.withOpacity(0.4), shape: BoxShape.circle),
                            ),
                          ),
                        Center(child: heroFigure(170)),
                        Positioned(
                          bottom: 10, left: 0, right: 0,
                          child: Column(
                            children: [
                              Text(hero["name"], style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
                              Text(hero["ar"] + "  -  " + hero["skill"], style: TextStyle(color: Colors.white70, fontSize: 14)),
                              Text(hero["desc"], style: TextStyle(color: Colors.white54, fontSize: 12)),
                              SizedBox(height: 6),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("HP ${hero["hp"]}  ", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                                  Text("SPD ${hero["speed"]}", style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // تحت: اختيار الشخصيات
                  Container(
                    height: 70,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        for (int i = 0; i < HEROES.length; i++)
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selected = i;
                                  shadowStep = 0;
                                  if (i == 0) startShadowIntro();
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  color: i == selected ? Color(HEROES[i]["color"]) : Colors.white10,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: i == selected ? Colors.white : Colors.transparent, width: 2),
                                ),
                                child: Center(
                                  child: Text(HEROES[i]["name"], style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  // تحت خالص: الازرار
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        bottomButton("LOBBY", true),
                        bottomButton("HEROES", false),
                        bottomButton("WEAPONS", false),
                        bottomButton("EVENTS", false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // اليمين: البانر
            Container(
              width: 150,
              padding: EdgeInsets.all(10),
              color: Colors.white.withOpacity(0.05),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      children: [
                        Text("SHADOW PATH", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13)),
                        SizedBox(height: 4),
                        Text("Season 06", style: TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
                    child: Text("HERO PASS", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
                    child: Text("SHOP", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                  Spacer(),
                  // زرار START
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => GamePage(hero: hero)));
                    },
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(16)),
                      child: Text("START", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text("HERO CUP - Solo", style: TextStyle(color: Colors.white54, fontSize: 10)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  final Map<String, dynamic> hero;
  GamePage({required this.hero});
  @override
  State<GamePage> createState() => GameState();
}

class GameState extends State<GamePage> {
  double px = 150;
  double py = 150;
  int hp = 100;
  int kills = 0;
  int alive = 20;
  List<Map<String, dynamic>> enemies = [];
  List<Map<String, dynamic>> bullets = [];

  @override
  void initState() {
    super.initState();
    hp = widget.hero["hp"];
    Random r = Random();
    for (int i = 0; i < 8; i++) {
      enemies.add({"x": 50.0 + r.nextInt(500).toDouble(), "y": 50.0 + r.nextInt(250).toDouble(), "hp": 50});
    }
    Timer.periodic(Duration(milliseconds: 50), (t) {
      if (!mounted) { t.cancel(); return; }
      setState(() {
        for (var e in enemies) {
          if (e["x"] < px) e["x"] += 1;
          if (e["x"] > px) e["x"] -= 1;
          if (e["y"] < py) e["y"] += 1;
          if (e["y"] > py) e["y"] -= 1;
          if ((e["x"] - px).abs() < 30 && (e["y"] - py).abs() < 30) {
            hp -= 1;
            if (hp <= 0) { hp = 0; t.cancel(); }
          }
        }
        for (var b in bullets) { b["x"] += 8; }
        bullets.removeWhere((b) => b["x"] > 800);
        for (var b in List.from(bullets)) {
          for (var e in List.from(enemies)) {
            if ((b["x"] - e["x"]).abs() < 25 && (b["y"] - e["y"]).abs() < 25) {
              e["hp"] -= 25;
              bullets.remove(b);
              if (e["hp"] <= 0) {
                enemies.remove(e);
                kills++;
                alive--;
              }
              break;
            }
          }
        }
      });
    });
  }

  void shoot() {
    setState(() {
      bullets.add({"x": px + 25, "y": py});
    });
  }

  @override
  Widget build(BuildContext context) {
    if (hp <= 0) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("GAME OVER", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
              Text("Kills: $kills", style: TextStyle(color: Colors.white70)),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () { Navigator.pop(context); }, child: Text("Back to Lobby")),
            ],
          ),
        ),
      );
    }
    if (enemies.isEmpty) {
      return Scaffold(
        backgroundColor: Color(0xFF0B0B12),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("HERO WIN!", style: TextStyle(color: Colors.amber, fontSize: 42, fontWeight: FontWeight.w900)),
              Text("انت البطل - Kills: $kills", style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () { Navigator.pop(context); }, child: Text("Back to Lobby")),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Color(0xFF1A1A2E),
      body: Stack(
        children: [
          // الخريطة
          Positioned.fill(
            child: Container(color: Color(0xFF16213E)),
          ),
          // الاعداء
          for (var e in enemies)
            Positioned(
              left: e["x"], top: e["y"],
              child: Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                child: Center(child: Text("E", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              ),
            ),
          // الرصاص
          for (var b in bullets)
            Positioned(
              left: b["x"], top: b["y"],
              child: Container(width: 12, height: 6, color: Colors.yellow),
            ),
          // اللاعب
          Positioned(
            left: px, top: py,
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: Color(widget.hero["color"]), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
              child: Center(child: Text(widget.hero["name"][0], style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900))),
            ),
          ),
          // فوق: HP و Kills
          Positioned(
            top: 10, left: 12,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
              child: Text("HP $hp  |  Kills $kills  |  Alive $alive", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
          // زرار ضرب
          Positioned(
            bottom: 20, right: 20,
            child: GestureDetector(
              onTap: shoot,
              child: Container(
                width: 70, height: 70,
                decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: Icon(Icons.gps_fixed, color: Colors.white, size: 32),
              ),
            ),
          ),
          // ازرار تحرك
          Positioned(
            bottom: 20, left: 20,
            child: Row(
              children: [
                GestureDetector(onTap: () { setState(() { px -= 20; }); }, child: Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle), child: Icon(Icons.arrow_back, color: Colors.white))),
                SizedBox(width: 8),
                GestureDetector(onTap: () { setState(() { px += 20; }); }, child: Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle), child: Icon(Icons.arrow_forward, color: Colors.white))),
                SizedBox(width: 8),
                GestureDetector(onTap: () { setState(() { py -= 20; }); }, child: Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle), child: Icon(Icons.arrow_upward, color: Colors.white))),
                SizedBox(width: 8),
                GestureDetector(onTap: () { setState(() { py += 20; }); }, child: Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle), child: Icon(Icons.arrow_downward, color: Colors.white))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
