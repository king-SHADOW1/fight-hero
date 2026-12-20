import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(FightHeroApp());
}

List<Map<String, dynamic>> HEROES = [
  {"name": "SHADOW", "ar": "شادو", "c": Color(0xFF7B2FFF), "hp": 90, "speed": 3.2, "skill": "SHADOW STRIKE", "desc": "ضربة ظل 128"},
  {"name": "KENGO", "ar": "كينغو", "c": Color(0xFFE53935), "hp": 100, "speed": 2.8, "skill": "SHADOW DASH", "desc": "اندفاع سريع"},
  {"name": "LIMIN", "ar": "ليمين", "c": Color(0xFF00C853), "hp": 80, "speed": 3.6, "skill": "DOUBLE HIT", "desc": "ضربتين ورا بعض"},
  {"name": "LEO", "ar": "ليو", "c": Color(0xFFFF9800), "hp": 100, "speed": 2.6, "skill": "HERO SHIELD", "desc": "درع 5 ثواني"},
  {"name": "NOOR", "ar": "نور", "c": Color(0xFFFFD54F), "hp": 85, "speed": 2.9, "skill": "HEAL LIGHT", "desc": "بترجع 30 دم"},
];

class FightHeroApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LobbyPage(),
    );
  }
}

class NinjaPainter extends CustomPainter {
  final Color color;
  final bool isEnemy;
  final bool attacking;
  NinjaPainter({required this.color, this.isEnemy = false, this.attacking = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final dark = Paint()..color = Colors.black;
    double w = size.width;
    double h = size.height;
    canvas.drawOval(Rect.fromLTWH(w * 0.3, h * 0.35, w * 0.4, h * 0.55), paint);
    canvas.drawCircle(Offset(w * 0.5, h * 0.25), w * 0.22, dark);
    canvas.drawCircle(Offset(w * 0.5, h * 0.25), w * 0.16, paint);
    canvas.drawRect(Rect.fromLTWH(w * 0.38, h * 0.22, w * 0.24, h * 0.05), Paint()..color = Colors.white);
    if (attacking) {
      canvas.drawRect(Rect.fromLTWH(w * 0.7, h * 0.1, w * 0.08, h * 0.8), Paint()..color = Colors.redAccent);
    } else {
      canvas.drawRect(Rect.fromLTWH(w * 0.68, h * 0.2, w * 0.06, h * 0.6), Paint()..color = Colors.grey.shade300);
    }
    canvas.drawRect(Rect.fromLTWH(w * 0.3, h * 0.6, w * 0.4, h * 0.07), Paint()..color = Colors.red);
    if (isEnemy) {
      canvas.drawCircle(Offset(w * 0.5, h * 0.05), w * 0.08, Paint()..color = Colors.red);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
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
    ctrl = AnimationController(vsync: this, duration: Duration(milliseconds: 900))..repeat(reverse: true);
  }
  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var hero = HEROES[selected];
    return Scaffold(
      backgroundColor: Color(0xFF12001F),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Text("FIGHT HERO", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(20)),
                    child: Text("12450  |  890", style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            Text("SHADOW VALLEY", style: TextStyle(color: Colors.purpleAccent, fontSize: 12, fontWeight: FontWeight.bold)),
            Expanded(
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1A0033), Color(0xFFFF6D00), Color(0xFF2A0033)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 30,
                    child: Container(width: 70, height: 70, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle)),
                  ),
                  Center(
                    child: AnimatedBuilder(
                      animation: ctrl,
                      builder: (_, __) {
                        return Transform.translate(
                          offset: Offset(0, -6 + ctrl.value * 12),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(width: 220, height: 260, child: CustomPaint(painter: NinjaPainter(color: hero["c"]))),
                              SizedBox(height: 8),
                              Text(hero["name"], style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
                              Text("${hero["ar"]} - ${hero["skill"]}", style: TextStyle(color: Colors.white70, fontSize: 14)),
                              Text(hero["desc"], style: TextStyle(color: Colors.white54, fontSize: 12)),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 74,
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  for (int i = 0; i < HEROES.length; i++)
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selected = i;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: i == selected ? HEROES[i]["c"] : Colors.white10,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: i == selected ? Colors.white : Colors.transparent, width: 2),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(width: 32, height: 36, child: CustomPaint(painter: NinjaPainter(color: HEROES[i]["c"]))),
                              Text(HEROES[i]["name"], style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(14),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => GamePage(hero: hero)));
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(16)),
                  child: Text("START - SHADOW VALLEY", textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
                ),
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
  double px = 600;
  double py = 600;
  double joyX = 0;
  double joyY = 0;
  double runAnim = 0;
  int hp = 100;
  int kills = 0;
  int ammo = 30;
  bool attacking = false;
  int showDamage = 0;
  String weapon = "SHADOW GUN";
  List<Map<String, dynamic>> enemies = [];
  List<Map<String, dynamic>> loots = [];
  late Timer timer;

  @override
  void initState() {
    super.initState();
    hp = widget.hero["hp"];
    Random r = Random();
    for (int i = 0; i < 6; i++) {
      enemies.add({"x": 200.0 + r.nextInt(800).toDouble(), "y": 200.0 + r.nextInt(800).toDouble(), "hp": 50});
    }
    loots = [
      {"x": 500.0, "y": 400.0, "name": "SHADOW GUN"},
      {"x": 800.0, "y": 700.0, "name": "KUNAI"},
      {"x": 300.0, "y": 800.0, "name": "MEDKIT"},
    ];
    timer = Timer.periodic(Duration(milliseconds: 30), (t) {
      if (!mounted) return;
      setState(() {
        double sp = widget.hero["speed"];
        px += joyX * sp;
        py += joyY * sp;
        px = px.clamp(0, 1200);
        py = py.clamp(0, 1200);
        bool moving = joyX.abs() > 0.1 || joyY.abs() > 0.1;
        if (moving) runAnim += 0.3;
        for (var e in enemies) {
          double dx = px - e["x"];
          double dy = py - e["y"];
          double d = sqrt(dx * dx + dy * dy);
          if (d > 10) {
            e["x"] += dx / d * 0.7;
            e["y"] += dy / d * 0.7;
          }
          if (d < 60) hp -= 1;
        }
        for (var l in List.from(loots)) {
          if ((l["x"] - px).abs() < 50 && (l["y"] - py).abs() < 50) {
            if (l["name"] == "MEDKIT") {
              hp = (hp + 30).clamp(0, 100);
            } else {
              weapon = l["name"];
              ammo = 30;
            }
            loots.remove(l);
          }
        }
        if (showDamage > 0) showDamage--;
        if (hp <= 0) {
          hp = 0;
          timer.cancel();
        }
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  void doAttack() {
    setState(() {
      attacking = true;
      showDamage = 20;
      ammo = (ammo - 1).clamp(0, 30);
    });
    Future.delayed(Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          attacking = false;
        });
      }
    });
    setState(() {
      for (var e in List.from(enemies)) {
        if ((e["x"] - px).abs() < 180 && (e["y"] - py).abs() < 180) {
          e["hp"] -= 32;
          if (e["hp"] <= 0) {
            enemies.remove(e);
            kills++;
          }
        }
      }
    });
  }

  void useSkill() {
    setState(() {
      if (widget.hero["name"] == "NOOR") hp = (hp + 30).clamp(0, 100);
      if (widget.hero["name"] == "SHADOW") px += 120;
      if (widget.hero["name"] == "KENGO") {
        for (var e in List.from(enemies)) {
          if ((e["x"] - px).abs() < 200 && (e["y"] - py).abs() < 200) {
            e["hp"] -= 50;
            if (e["hp"] <= 0) {
              enemies.remove(e);
              kills++;
            }
          }
        }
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
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Back to Lobby"),
              ),
            ],
          ),
        ),
      );
    }
    if (enemies.isEmpty) {
      return Scaffold(
        backgroundColor: Color(0xFF12001F),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("HERO WIN!", style: TextStyle(color: Colors.amber, fontSize: 42, fontWeight: FontWeight.w900)),
              Text("Kills: $kills - $weapon", style: TextStyle(color: Colors.white, fontSize: 18)),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Back to Lobby"),
              ),
            ],
          ),
        ),
      );
    }
    double camX = px - 200;
    double camY = py - 300;
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2A0033), Color(0xFFFF6D00), Color(0xFF1A3A1A)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Stack(
                children: [
                  for (int i = 0; i < 12; i++)
                    Positioned(
                      left: (i * 173) % 1200 - camX * 0.5,
                      top: 100 + (i * 211) % 800 - camY * 0.5,
                      child: Container(width: 70, height: 70, decoration: BoxDecoration(color: Colors.pink.withOpacity(0.4), shape: BoxShape.circle)),
                    ),
                  for (var l in loots)
                    Positioned(
                      left: l["x"] - camX,
                      top: l["y"] - camY,
                      child: Column(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white, width: 2)),
                            child: Center(child: Text(l["name"] == "MEDKIT" ? "+" : "W", style: TextStyle(fontWeight: FontWeight.w900))),
                          ),
                          Text(l["name"], style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  for (var e in enemies)
                    Positioned(
                      left: e["x"] - camX,
                      top: e["y"] - camY,
                      child: Column(
                        children: [
                          Container(
                            width: 40,
                            height: 6,
                            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: e["hp"] / 50,
                              child: Container(color: Colors.red),
                            ),
                          ),
                          Container(width: 45, height: 55, child: CustomPaint(painter: NinjaPainter(color: Colors.red.shade900, isEnemy: true))),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Positioned(
              bottom: 150,
              left: 0,
              right: 0,
              child: Center(
                child: Column(
                  children: [
                    if (showDamage > 0)
                      Text("128", style: TextStyle(color: Colors.redAccent, fontSize: 28, fontWeight: FontWeight.w900)),
                    if (attacking)
                      Container(width: 180, height: 6, decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(10))),
                    Container(width: 130, height: 170, child: CustomPaint(painter: NinjaPainter(color: widget.hero["c"], attacking: attacking))),
                    Container(width: 80, height: 10, decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(10))),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 12,
              right: 12,
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                    child: Text("${widget.hero["name"]}  HP $hp", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                  SizedBox(width: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                    child: Text("Remaining ${enemies.length}  |  Kills $kills", style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(12)),
                    child: Text("SHADOW VALLEY", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 48,
              left: 12,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                child: Text("$weapon  $ammo / 120  AUTO", style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 16,
              child: GestureDetector(
                onPanUpdate: (d) {
                  setState(() {
                    joyX = (d.delta.dx / 20).clamp(-1.0, 1.0);
                    joyY = (d.delta.dy / 20).clamp(-1.0, 1.0);
                  });
                },
                onPanEnd: (_) {
                  setState(() {
                    joyX = 0;
                    joyY = 0;
                  });
                },
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(color: Colors.white24, shape: BoxShape.circle, border: Border.all(color: Colors.white54, width: 2)),
                  child: Center(child: Container(width: 50, height: 50, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle))),
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              right: 16,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: useSkill,
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(color: Colors.purple, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                      child: Center(child: Text("SKILL", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold))),
                    ),
                  ),
                  SizedBox(height: 16),
                  GestureDetector(
                    onTap: doAttack,
                    child: Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3)),
                      child: Center(child: Text("ATTACK", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w900))),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
