import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() { runApp(FightHeroApp()); }

List<Map<String, dynamic>> HEROES = [
  {"name": "SHADOW", "ar": "شادو", "img": "assets/shadow.png", "hp": 90, "speed": 3.2, "skill": "خطوة الظل", "desc": "بيختفي 3 ثواني", "tilt": 0.15},
  {"name": "KENGO", "ar": "كينغو", "img": "assets/kengo.png", "hp": 100, "speed": 2.8, "skill": "تمزيق الظل", "desc": "بيمزق الظل بسيفه", "tilt": 0.25},
  {"name": "LIMIN", "ar": "ليمين", "img": "assets/limin.png", "hp": 80, "speed": 3.6, "skill": "ضربة مركزة", "desc": "طلقة مضاعفة", "tilt": 0.10},
  {"name": "LEO", "ar": "ليو", "img": "assets/leo.png", "hp": 100, "speed": 2.6, "skill": "درع البطل", "desc": "درع 5 ثواني", "tilt": 0.0},
  {"name": "NOOR", "ar": "نور", "img": "assets/noor.png", "hp": 85, "speed": 2.9, "skill": "نور الشفاء", "desc": "بترجع 30 دم", "tilt": 0.05},
];

class FightHeroApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LobbyPage());
  }
}

class LobbyPage extends StatefulWidget {
  @override
  State<LobbyPage> createState() => LobbyState();
}

class LobbyState extends State<LobbyPage> with SingleTickerProviderStateMixin {
  int selected = 0;
  late AnimationController ctrl;
  @override
  void initState() {
    super.initState();
    ctrl = AnimationController(vsync: this, duration: Duration(milliseconds: 800))..repeat(reverse: true);
  }
  @override
  void dispose() { ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    var hero = HEROES[selected];
    return Scaffold(
      backgroundColor: Color(0xFF0B0B12),
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Text("FIGHT HERO", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                        Spacer(),
                        Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20)), child: Text("12450 Coins | 890 Gems", style: TextStyle(color: Colors.amber, fontSize: 12))),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Positioned.fill(child: Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF0B0B12), Color(0xFF1A0A1A)], begin: Alignment.topCenter, end: Alignment.bottomCenter)))),
                        Center(
                          child: AnimatedBuilder(
                            animation: ctrl,
                            builder: (_, __) => Transform.translate(
                              offset: Offset(0, -4 + ctrl.value * 8),
                              child: Image.asset(hero["img"], height: 320, fit: BoxFit.contain),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 8, left: 0, right: 0,
                          child: Column(
                            children: [
                              Text(hero["name"], style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                              Text("${hero["ar"]} - ${hero["skill"]}", style: TextStyle(color: Colors.white70, fontSize: 14)),
                              Text(hero["desc"], style: TextStyle(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 68,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        for (int i = 0; i < HEROES.length; i++)
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => selected = i),
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: 4),
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(color: i == selected ? Colors.red : Colors.white10, borderRadius: BorderRadius.circular(12), border: Border.all(color: i == selected ? Colors.white : Colors.transparent, width: 2)),
                                child: Column(
                                  children: [
                                    Expanded(child: Image.asset(HEROES[i]["img"], fit: BoxFit.contain)),
                                    Text(HEROES[i]["name"], style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        for (var l in ["LOBBY", "HEROES", "WEAPONS", "EVENTS"])
                          Expanded(child: Container(margin: EdgeInsets.symmetric(horizontal: 4), padding: EdgeInsets.symmetric(vertical: 10), decoration: BoxDecoration(color: l == "LOBBY" ? Colors.red : Colors.white10, borderRadius: BorderRadius.circular(12)), child: Text(l, textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 155, padding: EdgeInsets.all(10), color: Colors.white.withOpacity(0.05),
              child: Column(
                children: [
                  Container(width: double.infinity, padding: EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(14)), child: Column(children: [Text("SHADOW PATH", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13)), Text("Season 06", style: TextStyle(color: Colors.white70, fontSize: 11))])),
                  SizedBox(height: 10),
                  Container(width: double.infinity, padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)), child: Text("HERO PASS", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12))),
                  SizedBox(height: 10),
                  Container(width: double.infinity, padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)), child: Text("SHOP", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12))),
                  Spacer(),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GamePage(hero: hero))),
                    child: Container(width: double.infinity, padding: EdgeInsets.symmetric(vertical: 18), decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(16)), child: Text("START", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900))),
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

class GameState extends State<GamePage> with SingleTickerProviderStateMixin {
  double px = 600, py = 600;
  double camX = 0, camY = 0;
  double joyX = 0, joyY = 0;
  bool moving = false;
  double runAnim = 0;
  int hp = 100, kills = 0;
  String weapon = "Fists";
  List<Map<String, dynamic>> enemies = [];
  List<Map<String, dynamic>> loots = [];
  List<Map<String, dynamic>> bullets = [];
  late Timer timer;
  late AnimationController animCtrl;

  @override
  void initState() {
    super.initState();
    hp = widget.hero["hp"];
    animCtrl = AnimationController(vsync: this, duration: Duration(milliseconds: 300))..repeat(reverse: true);
    Random r = Random();
    for (int i = 0; i < 7; i++) {
      enemies.add({"x": 200.0 + r.nextInt(900).toDouble(), "y": 200.0 + r.nextInt(900).toDouble(), "hp": 50});
    }
    loots = [
      {"x": 500.0, "y": 400.0, "name": "Katana", "icon": "Katana"},
      {"x": 800.0, "y": 700.0, "name": "Hero Gun", "icon": "Gun"},
      {"x": 300.0, "y": 800.0, "name": "Kunai", "icon": "Kunai"},
      {"x": 900.0, "y": 300.0, "name": "Medkit", "icon": "Med"},
    ];
    timer = Timer.periodic(Duration(milliseconds: 30), (t) {
      if (!mounted) return;
      setState(() {
        double sp = widget.hero["speed"];
        px += joyX * sp;
        py += joyY * sp;
        px = px.clamp(0, 1200);
        py = py.clamp(0, 1200);
        moving = joyX.abs() > 0.1 || joyY.abs() > 0.1;
        if (moving) runAnim += 0.3;
        camX = px - 200;
        camY = py - 150;
        for (var e in enemies) {
          double dx = px - e["x"];
          double dy = py - e["y"];
          double d = sqrt(dx * dx + dy * dy);
          if (d > 10) { e["x"] += dx / d * 0.8; e["y"] += dy / d * 0.8; }
          if (d < 50) hp -= 1;
        }
        for (var b in bullets) { b["x"] += b["dx"] * 9; b["y"] += b["dy"] * 9; }
        bullets.removeWhere((b) => b["x"] < 0 || b["x"] > 1200 || b["y"] < 0 || b["y"] > 1200);
        for (var b in List.from(bullets)) {
          for (var e in List.from(enemies)) {
            if ((b["x"] - e["x"]).abs() < 40 && (b["y"] - e["y"]).abs() < 40) {
              e["hp"] -= 25;
              bullets.remove(b);
              if (e["hp"] <= 0) { enemies.remove(e); kills++; }
              break;
            }
          }
        }
        for (var l in List.from(loots)) {
          if ((l["x"] - px).abs() < 45 && (l["y"] - py).abs() < 45) {
            if (l["name"] == "Medkit") {
              hp = (hp + 30).clamp(0, 100);
            } else {
              weapon = l["name"];
            }
            loots.remove(l);
          }
        }
        if (hp <= 0) { hp = 0; timer.cancel(); }
      });
    });
  }

  @override
  void dispose() { timer.cancel(); animCtrl.dispose(); super.dispose(); }

  void shoot(double dx, double dy) {
    if (dx == 0 && dy == 0) dx = 1;
    setState(() { bullets.add({"x": px, "y": py, "dx": dx, "dy": dy}); });
  }

  void useSkill() {
    setState(() {
      if (widget.hero["name"] == "NOOR") hp = (hp + 30).clamp(0, 100);
      if (widget.hero["name"] == "SHADOW") px += 120;
      if (widget.hero["name"] == "KENGO") {
        for (var e in enemies) {
          if ((e["x"] - px).abs() < 120 && (e["y"] - py).abs() < 120) e["hp"] -= 50;
        }
        enemies.removeWhere((e) => e["hp"] <= 0);
      }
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
              ElevatedButton(onPressed: () => Navigator.pop(context), child: Text("Back to Lobby")),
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
              Text("Kills: $kills - Weapon: $weapon", style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: Text("Back to Lobby")),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Transform(
            transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(0.45),
            alignment: Alignment.center,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Color(0xFF0F2A1A),
              child: Stack(
                children: [
                  for (int i = 0; i < 20; i++)
                    Positioned(
                      left: (i * 173) % 1200 - camX * 0.5,
                      top: (i * 211) % 1200 - camY * 0.5,
                      child: Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.green.withOpacity(0.15), border: Border.all(color: Colors.green.withOpacity(0.2)))),
                    ),
                  for (var l in loots)
                    Positioned(
                      left: l["x"] - camX,
                      top: l["y"] - camY,
                      child: Column(
                        children: [
                          Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(12)), child: Center(child: Text(l["icon"], style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)))),
                          Text(l["name"], style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  for (var e in enemies)
                    Positioned(
                      left: e["x"] - camX,
                      top: e["y"] - camY,
                      child: Container(width: 55, height: 80, decoration: BoxDecoration(color: Colors.red.shade900, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.white, width: 2)), child: Center(child: Text("ENEMY", style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)))),
                    ),
                  Positioned(
                    left: px - camX - 35,
                    top: py - camY - 55,
                    child: Transform.rotate(
                      angle: moving ? widget.hero["tilt"] : 0,
                      child: Transform.translate(
                        offset: Offset(0, moving ? sin(runAnim) * 4 : 0),
                        child: Image.asset(widget.hero["img"], width: 70, height: 110, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                  for (var b in bullets)
                    Positioned(left: b["x"] - camX, top: b["y"] - camY, child: Container(width: 12, height: 6, color: Colors.yellow)),
                ],
              ),
            ),
          ),
          Positioned(
            top: 10, left: 12, right: 12,
            child: Row(
              children: [
                Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)), child: Text("HP $hp | Kills $kills | ${widget.hero["name"]} | $weapon", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12))),
                Spacer(),
                Container(padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)), child: Text("Alive ${enemies.length}", style: TextStyle(color: Colors.white, fontSize: 12))),
              ],
            ),
          ),
          Positioned(
            bottom: 20, left: 20,
            child: GestureDetector(
              onPanUpdate: (d) { setState(() { joyX = (d.delta.dx / 20).clamp(-1.0, 1.0); joyY = (d.delta.dy / 20).clamp(-1.0, 1.0); }); },
              onPanEnd: (_) => setState(() { joyX = 0; joyY = 0; }),
              child: Container(width: 120, height: 120, decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle, border: Border.all(color: Colors.white54, width: 2)), child: Center(child: Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle)))),
            ),
          ),
          Positioned(
            bottom: 20, right: 20,
            child: Row(
              children: [
                GestureDetector(onTap: useSkill, child: Container(width: 60, height: 60, decoration: BoxDecoration(color: Colors.purple, shape: BoxShape.circle), child: Center(child: Text("SKILL", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))))),
                SizedBox(width: 10),
                GestureDetector(onTap: () => shoot(joyX, joyY), child: Container(width: 75, height: 75, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle), child: Icon(Icons.gps_fixed, color: Colors.white, size: 32))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
