import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';

void main() => runApp(const FITFysioApp());

class FITFysioApp extends StatelessWidget {
  const FITFysioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FIT fysio',
      debugShowCheckedModeBanner: false, // Verwijdert de debug-banner rechtsboven
      theme: ThemeData(
        primaryColor: const Color(0xFF00A0B0), // Petrol
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF00A0B0),
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      // We starten nu in het MainScreen in plaats van direct in HomeScreen
      home: const MainScreen(),
    );
  }
}

// Constants
class AppColors {
  static const petrol = Color(0xFF00A0B0);
  static const success = Colors.green;
  static const warning = Colors.orange;
  static const lightGrey = Color(0xFFF5F5F5);
}

class AppSpacing {
  static const small = 8.0;
  static const medium = 16.0;
  static const large = 20.0;
  static const xlarge = 40.0;
}

// Models
class Activity {
  final String name;
  final double progress;
  final Color color;

  Activity({
    required this.name,
    required this.progress,
    required this.color,
  });
}

class Exercise {
  final String name;
  final int sets;
  final int reps;
  final int secs;

  Exercise({
    required this.name,
    required this.sets,
    this.reps = 0,
    this.secs = 0,
  });
}

// --- NIEUW: Main Navigation Screen ---
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Lijst met de pagina's waar de menubalk tussen schakelt
  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    InfoScreen(),
    SettingsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'Informatie',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Instellingen',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.petrol,
        onTap: _onItemTapped,
      ),
    );
  }
}

// --- NIEUW: Informatie Scherm ---
class InfoScreen extends StatelessWidget {
  const InfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informatie')),
      body: const Padding(
        padding: EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Over FIT fysio',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.petrol),
            ),
            SizedBox(height: AppSpacing.medium),
            Text(
              'Hier kun je informatie plaatsen over de app, de fysiotherapiepraktijk, contactgegevens of algemene gezondheidstips. Deze pagina kun je later verder uitbreiden.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

// --- NIEUW: Instellingen Scherm ---
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  bool darkTheme = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Instellingen')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Notificaties ontvangen'),
            activeColor: AppColors.petrol,
            value: notificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                notificationsEnabled = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Donker thema (Demo)'),
            activeColor: AppColors.petrol,
            value: darkTheme,
            onChanged: (bool value) {
              setState(() {
                darkTheme = value;
              });
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: AppColors.petrol),
            title: const Text('Profiel aanpassen'),
            onTap: () {
              // Hier kun je later een profielscherm aan koppelen
            },
          ),
        ],
      ),
    );
  }
}

// --- Home Screen ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int steps = 8567;
  static const double distance = 7.2;
  
  late final List<Activity> activities = [
    Activity(name: 'Bewegen', progress: 0.8, color: AppColors.petrol),
    Activity(name: 'Trainen', progress: 0.6, color: AppColors.success),
    Activity(name: 'Staan', progress: 0.9, color: AppColors.warning),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FIT fysio')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          children: [
            _buildActivityRings(),
            const SizedBox(height: AppSpacing.large),
            _buildStatsCard(),
            const SizedBox(height: AppSpacing.large),
            _buildTrendAndMedalRow(),
            const SizedBox(height: AppSpacing.large),
            _buildTipCard(),
            const SizedBox(height: AppSpacing.large),
            _buildExercisesButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityRings() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: activities
          .map((activity) => ActivityRing(activity: activity))
          .toList(),
    );
  }

  Widget _buildStatsCard() {
    return Card(
      color: AppColors.lightGrey,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          children: [
            Text(
              '${NumberFormat().format(steps)} stappen',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.petrol,
              ),
            ),
            Text(
              '${distance}km',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendAndMedalRow() {
    return Row(
      children: const [
        Expanded(
          child: TrendCard(
            title: '↑ Stappen',
            subtitle: 'Week trend',
          ),
        ),
        SizedBox(width: AppSpacing.medium),
        Expanded(
          child: MedalCard(
            medal: '🏅 Goud',
            description: '10000 stappen',
          ),
        ),
      ],
    );
  }

  Widget _buildTipCard() {
    return const TipCard(
      tip: 'Drink 2L water vandaag voor betere prestaties.',
    );
  }

  Widget _buildExercisesButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ExercisesScreen()),
      ),
      icon: const Icon(Icons.fitness_center),
      label: const Text('Oefeningen'),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.petrol,
        foregroundColor: Colors.white, // Zorgt voor witte tekst/icon op de knop
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    );
  }
}

// Activity Ring Widget
class ActivityRing extends StatelessWidget {
  final Activity activity;

  const ActivityRing({
    Key? key,
    required this.activity,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 60,
          height: 60,
          child: CustomPaint(
            painter: RingPainter(
              progress: activity.progress,
              color: activity.color,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.small),
        Text(
          activity.name,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        Text(
          '${(activity.progress * 100).toInt()}%',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// Ring Painter
class RingPainter extends CustomPainter {
  final double progress;
  final Color color;

  RingPainter({
    required this.progress,
    required this.color,
  });

  static const double _strokeWidth = 8;
  static const double _padding = 5;
  static const double _degrees90 = 90 * 3.14159 / 180;
  static const double _fullCircle = 2 * 3.14159;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - _padding;

    _drawBackgroundRing(canvas, center, radius);
    _drawProgressRing(canvas, center, radius);
  }

  void _drawBackgroundRing(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..strokeWidth = _strokeWidth
      ..style = PaintingStyle.stroke
      ..color = Colors.grey[300]!;
    canvas.drawCircle(center, radius, paint);
  }

  void _drawProgressRing(Canvas canvas, Offset center, double radius) {
    final arcPaint = Paint()
      ..strokeWidth = _strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -_degrees90,
      progress * _fullCircle,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(RingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

// Trend Card
class TrendCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const TrendCard({
    Key? key,
    required this.title,
    required this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.lightGrey,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.petrol,
              ),
            ),
            const SizedBox(height: AppSpacing.small),
            Text(subtitle),
          ],
        ),
      ),
    );
  }
}

// Medal Card
class MedalCard extends StatelessWidget {
  final String medal;
  final String description;

  const MedalCard({
    Key? key,
    required this.medal,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.lightGrey,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          children: [
            Text(medal, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: AppSpacing.small),
            Text(description),
          ],
        ),
      ),
    );
  }
}

// Tip Card
class TipCard extends StatelessWidget {
  final String tip;

  const TipCard({
    Key? key,
    required this.tip,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.lightGrey,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Row(
          children: [
            const Icon(Icons.lightbulb, color: AppColors.petrol),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Text(
                tip,
                style: TextStyle(color: Colors.grey[700]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Exercises Screen
class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({Key? key}) : super(key: key);

  static final List<Exercise> exercises = [
    Exercise(name: 'Squats', sets: 3, reps: 12),
    Exercise(name: 'Plank', sets: 3, secs: 30),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Oefeningen')),
      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return _buildExerciseListTile(context, exercises[index]);
        },
      ),
    );
  }

  Widget _buildExerciseListTile(BuildContext context, Exercise exercise) {
    return ListTile(
      leading: const Icon(Icons.fitness_center, color: AppColors.petrol),
      title: Text(exercise.name),
      subtitle: Text(
        '${exercise.sets} sets x ${exercise.reps > 0 ? exercise.reps : exercise.secs}${exercise.reps > 0 ? ' reps' : 's'}',
      ),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ExerciseDetail(exercise: exercise),
        ),
      ),
    );
  }
}

// Exercise Detail Screen
class ExerciseDetail extends StatefulWidget {
  final Exercise exercise;

  const ExerciseDetail({
    Key? key,
    required this.exercise,
  }) : super(key: key);

  @override
  State<ExerciseDetail> createState() => _ExerciseDetailState();
}

class _ExerciseDetailState extends State<ExerciseDetail> {
  int currentSet = 1;
  int timeRemaining = 0;
  Timer? timer;
  bool isRunning = false;

  @override
  void initState() {
    super.initState();
    timeRemaining = widget.exercise.secs > 0
        ? widget.exercise.secs
        : widget.exercise.reps;
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    setState(() {
      isRunning = !isRunning;
    });

    if (isRunning) {
      _startTimer();
    } else {
      timer?.cancel();
    }
  }

  void _startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        timeRemaining--;
        if (timeRemaining <= 0) {
          _completeSet();
        }
      });
    });
  }

  void _completeSet() {
    timer?.cancel();
    setState(() {
      isRunning = false;
      if (currentSet < widget.exercise.sets) {
        currentSet++;
        timeRemaining = widget.exercise.secs > 0
            ? widget.exercise.secs
            : widget.exercise.reps;
      } else {
        _showCompletionDialog();
      }
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Oefening voltooid!'),
        content: Text('${widget.exercise.name} is voltooid!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(
              context,
              (route) => route.isFirst,
            ),
            child: const Text('Terug'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = currentSet / widget.exercise.sets;

    return Scaffold(
      appBar: AppBar(title: Text(widget.exercise.name)),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${widget.exercise.sets} sets',
              style: const TextStyle(
                fontSize: 24,
                color: AppColors.petrol,
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            SizedBox(
              width: 120,
              height: 120,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 6,
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              '$currentSet / ${widget.exercise.sets}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: AppSpacing.xlarge),
            GestureDetector(
              onTap: _toggleTimer,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isRunning ? AppColors.success : AppColors.petrol,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isRunning ? '$timeRemaining' : 'Start',
                        style: const TextStyle(
                          fontSize: 48,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (isRunning)
                        Text(
                          widget.exercise.secs > 0 ? 'seconden' : 'herhalingen',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
