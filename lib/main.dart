import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';
import 'dart:math';
import 'login_screen.dart';
import 'weekdoelen_screen.dart';
import 'chat_screen.dart';

import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('nl', null);
  runApp(const FITFysioApp());
}

// ─────────────────────────────────────────────
// APP COLORS & SPACING
// ─────────────────────────────────────────────
class AppColors {
  static const petrol = Color(0xFF00868F);
  static const petrolLight = Color(0xFFE0F4F5);
  static const petrolDark = Color(0xFF005F66);
  static const background = Color(0xFFF2F5F7);
  static const cardWhite = Colors.white;
  static const textDark = Color(0xFF1A2C34);
  static const textMid = Color(0xFF5A7178);
  static const success = Color(0xFF4CAF82);
  static const warning = Color(0xFFEF8C3A);
  static const danger = Color(0xFFE05252);
}

class AppSpacing {
  static const xs = 4.0;
  static const small = 8.0;
  static const medium = 16.0;
  static const large = 24.0;
  static const xlarge = 40.0;
}

// ─────────────────────────────────────────────
// MODELS
// ─────────────────────────────────────────────
class Exercise {
  final String name;
  final int sets;
  final int reps;
  final int secs;
  final bool isTherapistAssigned;
  final String? videoUrl;
  final String? description;

  Exercise({
    required this.name,
    required this.sets,
    this.reps = 0,
    this.secs = 0,
    this.isTherapistAssigned = false,
    this.videoUrl,
    this.description,
  });
}

class CoachMessage {
  final String sender;
  final String message;
  final DateTime timestamp;

  CoachMessage({
    required this.sender,
    required this.message,
    required this.timestamp,
  });
}

class HealthRoute {
  final String name;
  final String description;
  final String distance;
  final String difficulty;
  final IconData icon;

  HealthRoute({
    required this.name,
    required this.description,
    required this.distance,
    required this.difficulty,
    required this.icon,
  });
}

// ─────────────────────────────────────────────
// GLOBAL STATE (simplified, no provider)
// ─────────────────────────────────────────────
class AppState {
  static double vasScore = 3.0;
  static double energyScore = 6.0;
  static List<double> weeklySteps = [6200, 8100, 7400, 9200, 8567, 5300, 7800];
  static List<double> weeklyVas = [4.0, 3.5, 5.0, 3.0, 3.0, 4.5, 3.0];
  static List<CoachMessage> messages = [
    CoachMessage(
      sender: 'Fysiotherapeut',
      message:
          'Goed bezig deze week Vergeet niet de heupstretch toe te voegen na je squats. Doe dit 3x per dag.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    CoachMessage(
      sender: 'Fysiotherapeut',
      message:
          'Let op je zithouding bij het werken. Zet een wekker elk uur om even te bewegen!',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];
  static double weight = 78.5;
  static double bloodPressureSys = 120;
  static double bloodPressureDia = 80;
  static double heartRate = 68;
  static double sleepHours = 7.2;
}

// ─────────────────────────────────────────────
// MAIN APP
// ─────────────────────────────────────────────
class FITFysioApp extends StatelessWidget {
  const FITFysioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FIT fysio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.petrol,
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'Georgia',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          foregroundColor: AppColors.textDark,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: AppColors.textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Georgia',
          ),
        ),
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.petrol,
          background: AppColors.background,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// MAIN NAVIGATION
// ─────────────────────────────────────────────
class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    WeekdoelenScreen(),
    ExercisesScreen(),
    InfoScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Color(0x15000000),
              blurRadius: 12,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.check_circle_rounded),
              label: 'Doelen',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center_rounded),
              label: 'Oefeningen',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.map_rounded),
              label: 'Informatie',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_rounded),
              label: 'Instellingen',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: AppColors.petrol,
          unselectedItemColor: AppColors.textMid,
          elevation: 0,
          onTap: (i) => setState(() => _selectedIndex = i),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HOME SCREEN
// ─────────────────────────────────────────────
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int steps = 8567;
  static const double distance = 7.2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.petrol,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.favorite_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            const Text('FIT fysio'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.chat_bubble_rounded,
              color: AppColors.petrol,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.medium),
            child: CircleAvatar(
              backgroundColor: AppColors.petrolLight,
              radius: 18,
              child: const Text(
                'P',
                style: TextStyle(
                  color: AppColors.petrol,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGreeting(),
            const SizedBox(height: AppSpacing.medium),
            _buildStepsCard(),
            const SizedBox(height: AppSpacing.medium),
            _buildWeeklyStepsChart(),
            const SizedBox(height: AppSpacing.medium),
            _buildVasCard(),
            const SizedBox(height: AppSpacing.medium),
            _buildVasChart(),
            const SizedBox(height: AppSpacing.medium),
            _buildHealthDataCard(),
            const SizedBox(height: AppSpacing.medium),
            _buildCoachMessagesCard(),
            const SizedBox(height: AppSpacing.medium),
            _buildTipCard(),
            const SizedBox(height: AppSpacing.medium),
          ],
        ),
      ),
    );
  }

  Widget _buildGreeting() {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Goedemorgen'
        : hour < 17
        ? 'Goedemiddag'
        : 'Goedenavond';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        Text(
          DateFormat('EEEE d MMMM', 'nl').format(DateTime.now()),
          style: const TextStyle(color: AppColors.textMid, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildStepsCard() {
    return _Card(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.petrolLight,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.directions_walk_rounded,
              color: AppColors.petrol,
              size: 32,
            ),
          ),
          const SizedBox(width: AppSpacing.medium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stappen vandaag',
                  style: TextStyle(color: AppColors.textMid, fontSize: 13),
                ),
                Text(
                  NumberFormat('#,###').format(steps),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.petrol,
                  ),
                ),
                Text(
                  '${distance}km · Doel: 10.000',
                  style: const TextStyle(
                    color: AppColors.textMid,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 48,
            height: 48,
            child: CustomPaint(
              painter: _MiniRingPainter(steps / 10000, AppColors.petrol),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyStepsChart() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Stappen — week overzicht',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          const Text(
            'Maandag t/m zondag',
            style: TextStyle(color: AppColors.textMid, fontSize: 12),
          ),
          const SizedBox(height: AppSpacing.medium),
          SizedBox(
            height: 100,
            child: _LineChart(
              data: AppState.weeklySteps,
              color: AppColors.petrol,
              maxY: 12000,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Ma', 'Di', 'Wo', 'Do', 'Vr', 'Za', 'Zo']
                .map(
                  (d) => Text(
                    d,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMid,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildVasCard() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.monitor_heart_rounded, color: AppColors.petrol),
              const SizedBox(width: AppSpacing.small),
              const Text(
                'Dagelijkse check-in',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          _buildSliderRow(
            'Pijncijfer (VAS)',
            AppState.vasScore,
            0,
            10,
            AppColors.danger,
            (v) {
              setState(() => AppState.vasScore = v);
            },
          ),
          const SizedBox(height: AppSpacing.small),
          _buildSliderRow(
            'Energieniveau',
            AppState.energyScore,
            0,
            10,
            AppColors.success,
            (v) {
              setState(() => AppState.energyScore = v);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSliderRow(
    String label,
    double value,
    double min,
    double max,
    Color color,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(color: AppColors.textMid, fontSize: 13),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                value.toStringAsFixed(1),
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            thumbColor: color,
            inactiveTrackColor: color.withOpacity(0.2),
            overlayColor: color.withOpacity(0.1),
            trackHeight: 4,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: 20,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildVasChart() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pijn — week overzicht',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          const Text(
            'VAS score (0 = geen pijn, 10 = ergste pijn)',
            style: TextStyle(color: AppColors.textMid, fontSize: 12),
          ),
          const SizedBox(height: AppSpacing.medium),
          SizedBox(
            height: 100,
            child: _LineChart(
              data: AppState.weeklyVas,
              color: AppColors.danger,
              maxY: 10,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Ma', 'Di', 'Wo', 'Do', 'Vr', 'Za', 'Zo']
                .map(
                  (d) => Text(
                    d,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMid,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthDataCard() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.watch_rounded, color: AppColors.petrol),
              const SizedBox(width: AppSpacing.small),
              const Text(
                'Gezondheidsdata',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              Text(
                'Smartwatch',
                style: TextStyle(color: AppColors.textMid, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          Row(
            children: [
              Expanded(
                child: _HealthDataTile(
                  icon: Icons.monitor_weight_rounded,
                  label: 'Gewicht',
                  value: '${AppState.weight} kg',
                  color: AppColors.petrol,
                ),
              ),
              Expanded(
                child: _HealthDataTile(
                  icon: Icons.favorite_rounded,
                  label: 'Hartslag',
                  value: '${AppState.heartRate.toInt()} bpm',
                  color: AppColors.danger,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.small),
          Row(
            children: [
              Expanded(
                child: _HealthDataTile(
                  icon: Icons.bloodtype_rounded,
                  label: 'Bloeddruk',
                  value:
                      '${AppState.bloodPressureSys.toInt()}/${AppState.bloodPressureDia.toInt()}',
                  color: AppColors.warning,
                ),
              ),
              Expanded(
                child: _HealthDataTile(
                  icon: Icons.bedtime_rounded,
                  label: 'Slaap',
                  value: '${AppState.sleepHours}u',
                  color: AppColors.petrolDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCoachMessagesCard() {
    final latest = AppState.messages.first;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.chat_bubble_rounded, color: AppColors.petrol),
              const SizedBox(width: AppSpacing.small),
              const Text(
                'Bericht van therapeut',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.medium),
          Container(
            padding: const EdgeInsets.all(AppSpacing.medium),
            decoration: BoxDecoration(
              color: AppColors.petrolLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              latest.message,
              style: const TextStyle(color: AppColors.textDark, fontSize: 14),
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            _formatTimestamp(latest.timestamp),
            style: const TextStyle(color: AppColors.textMid, fontSize: 12),
          ),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} minuten geleden';
    if (diff.inHours < 24) return '${diff.inHours} uur geleden';
    return '${diff.inDays} dag(en) geleden';
  }

  Widget _buildTipCard() {
    return _Card(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.petrolLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.lightbulb_rounded, color: AppColors.petrol),
          ),
          const SizedBox(width: AppSpacing.medium),
          const Expanded(
            child: Text(
              'Drink 2L water vandaag. Dit helpt bij spierhertel en concentratie.',
              style: TextStyle(color: AppColors.textDark, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// EXERCISES SCREEN
// ─────────────────────────────────────────────
class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({Key? key}) : super(key: key);

  @override
  State<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends State<ExercisesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static final List<Exercise> generalExercises = [
    Exercise(
      name: 'Wandeling (30 min)',
      sets: 1,
      secs: 1800,
      isTherapistAssigned: false,
      description:
          'Rustige wandeling op eigen tempo. Goed voor de algemene conditie en bloeddruk.',
    ),
    Exercise(
      name: 'Squats',
      sets: 3,
      reps: 12,
      isTherapistAssigned: false,
      description:
          'Basis krachtoefening voor benen en bilspieren. Knieën niet voorbij de tenen.',
    ),
    Exercise(
      name: 'Plank',
      sets: 3,
      secs: 30,
      isTherapistAssigned: false,
      description:
          'Kernkrachtoefening. Houd een rechte lijn van hoofd tot hiel.',
    ),
  ];

  static final List<Exercise> therapistExercises = [
    Exercise(
      name: 'Heupstretch (links)',
      sets: 3,
      secs: 20,
      isTherapistAssigned: true,
      description:
          'Specifiek voor uw klachten. Ga in knieligging en duw de heup voorzichtig naar voren. Gevoel van lichte rek is goed.',
    ),
    Exercise(
      name: 'Schouderrotatie oefening',
      sets: 2,
      reps: 10,
      isTherapistAssigned: true,
      description:
          'Arm zijwaarts op schouderhoogte, draai langzaam naar binnen en buiten. Geen pijn — stop bij 4+ VAS.',
    ),
    Exercise(
      name: 'Nekstabilisatie',
      sets: 3,
      secs: 10,
      isTherapistAssigned: true,
      description:
          'Kin licht intrekken, nek recht houden. Langzaam uitvoeren. 3x per dag doen.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Oefeningen'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.petrol,
          unselectedLabelColor: AppColors.textMid,
          indicatorColor: AppColors.petrol,
          tabs: const [
            Tab(text: 'Algemeen'),
            Tab(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Van therapeut'),
                  SizedBox(width: 6),
                  CircleAvatar(
                    backgroundColor: AppColors.petrol,
                    radius: 9,
                    child: Text(
                      '3',
                      style: TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildExerciseList(generalExercises),
          _buildExerciseList(therapistExercises),
        ],
      ),
    );
  }

  Widget _buildExerciseList(List<Exercise> exercises) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.medium),
      itemCount: exercises.length,
      itemBuilder: (context, index) {
        final ex = exercises[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.medium),
          child: _Card(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ExerciseDetail(exercise: ex)),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: ex.isTherapistAssigned
                        ? AppColors.petrol
                        : AppColors.petrolLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.fitness_center_rounded,
                    color: ex.isTherapistAssigned
                        ? Colors.white
                        : AppColors.petrol,
                  ),
                ),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            ex.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          if (ex.isTherapistAssigned) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.petrolLight,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Therapeut',
                                style: TextStyle(
                                  color: AppColors.petrol,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${ex.sets} sets · ${ex.reps > 0 ? '${ex.reps} reps' : '${ex.secs}s'}',
                        style: const TextStyle(
                          color: AppColors.textMid,
                          fontSize: 13,
                        ),
                      ),
                      if (ex.description != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          ex.description!,
                          style: const TextStyle(
                            color: AppColors.textMid,
                            fontSize: 12,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textMid,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// EXERCISE DETAIL
// ─────────────────────────────────────────────
class ExerciseDetail extends StatefulWidget {
  final Exercise exercise;

  const ExerciseDetail({Key? key, required this.exercise}) : super(key: key);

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
    setState(() => isRunning = !isRunning);
    if (isRunning) {
      timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() {
          timeRemaining--;
          if (timeRemaining <= 0) {
            timer?.cancel();
            isRunning = false;
            if (currentSet < widget.exercise.sets) {
              currentSet++;
              timeRemaining = widget.exercise.secs > 0
                  ? widget.exercise.secs
                  : widget.exercise.reps;
            } else {
              _showCompletionDialog();
            }
          }
        });
      });
    } else {
      timer?.cancel();
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Oefening voltooid! 🎉'),
        content: Text('${widget.exercise.name} afgerond!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(context, (r) => r.isFirst),
            child: const Text(
              'Terug',
              style: TextStyle(color: AppColors.petrol),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.exercise.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.exercise.isTherapistAssigned)
              Container(
                padding: const EdgeInsets.all(AppSpacing.medium),
                decoration: BoxDecoration(
                  color: AppColors.petrolLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.medical_services_rounded,
                      color: AppColors.petrol,
                    ),
                    const SizedBox(width: AppSpacing.small),
                    const Expanded(
                      child: Text(
                        'Toegewezen door uw fysiotherapeut',
                        style: TextStyle(
                          color: AppColors.petrol,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            if (widget.exercise.isTherapistAssigned)
              const SizedBox(height: AppSpacing.medium),

            // Video placeholder
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: const Color(0xFF1A2C34),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(
                    Icons.play_circle_fill_rounded,
                    color: Colors.white,
                    size: 64,
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.petrol,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Video instructie',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.medium),

            if (widget.exercise.description != null)
              _Card(
                child: Text(
                  widget.exercise.description!,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ),

            const SizedBox(height: AppSpacing.medium),
            _Card(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatBadge(
                        label: 'Sets',
                        value: '${widget.exercise.sets}',
                      ),
                      _StatBadge(
                        label: widget.exercise.reps > 0 ? 'Reps' : 'Seconden',
                        value:
                            '${widget.exercise.reps > 0 ? widget.exercise.reps : widget.exercise.secs}',
                      ),
                      _StatBadge(label: 'Huidige set', value: '$currentSet'),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.large),
                  LinearProgressIndicator(
                    value: currentSet / widget.exercise.sets,
                    backgroundColor: AppColors.petrolLight,
                    valueColor: const AlwaysStoppedAnimation(AppColors.petrol),
                    borderRadius: BorderRadius.circular(4),
                    minHeight: 8,
                  ),
                  const SizedBox(height: AppSpacing.large),
                  GestureDetector(
                    onTap: _toggleTimer,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isRunning ? AppColors.success : AppColors.petrol,
                        boxShadow: [
                          BoxShadow(
                            color:
                                (isRunning
                                        ? AppColors.success
                                        : AppColors.petrol)
                                    .withOpacity(0.35),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isRunning ? '$timeRemaining' : 'Start',
                            style: const TextStyle(
                              fontSize: 40,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isRunning)
                            Text(
                              widget.exercise.secs > 0 ? 'seconden' : 'reps',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white70,
                              ),
                            ),
                        ],
                      ),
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

// ─────────────────────────────────────────────
// INFO SCREEN (routes + coaching berichten)
// ─────────────────────────────────────────────
class InfoScreen extends StatefulWidget {
  const InfoScreen({Key? key}) : super(key: key);

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static final List<HealthRoute> routes = [
    HealthRoute(
      name: 'Heemskerk Centrum Route',
      description:
          'Wandelroute langs het historische centrum, door het Assumburg park en terug via de Rijksweg.',
      distance: '3.2 km',
      difficulty: 'Makkelijk',
      icon: Icons.park_rounded,
    ),
    HealthRoute(
      name: 'Duinroute Noord',
      description:
          'Wandelroute richting de duinen via Meerplein. Groene omgeving, rustige paden — ideaal voor herstel.',
      distance: '5.4 km',
      difficulty: 'Gemiddeld',
      icon: Icons.terrain_rounded,
    ),
    HealthRoute(
      name: 'Binnenduinrandpad',
      description:
          'Rustig pad langs de rand van de duinen. Goed voor ontspanning en ademhalingsoefeningen.',
      distance: '7.1 km',
      difficulty: 'Gemiddeld',
      icon: Icons.nature_rounded,
    ),
    HealthRoute(
      name: 'Korte Herstelwandeling',
      description:
          'Een korte wandeling door de wijk, geschikt na een oefensessie of als dagelijkse beweegpauze.',
      distance: '1.8 km',
      difficulty: 'Makkelijk',
      icon: Icons.directions_walk_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informatie'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.petrol,
          unselectedLabelColor: AppColors.textMid,
          indicatorColor: AppColors.petrol,
          tabs: const [
            Tab(text: 'Beweegroutes'),
            Tab(text: 'Berichten'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildRoutes(), _buildMessages()],
      ),
    );
  }

  Widget _buildRoutes() {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.medium),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.petrol, AppColors.petrolDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.location_on_rounded, color: Colors.white),
              SizedBox(height: AppSpacing.small),
              Text(
                'Beweegroutes Heemskerk',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Laagdrempelige routes in de natuur rondom het centrum',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        ...routes.map(
          (r) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.medium),
            child: _Card(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.petrolLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(r.icon, color: AppColors.petrol),
                  ),
                  const SizedBox(width: AppSpacing.medium),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          r.description,
                          style: const TextStyle(
                            color: AppColors.textMid,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _TagChip(r.distance, AppColors.petrol),
                            const SizedBox(width: 8),
                            _TagChip(
                              r.difficulty,
                              r.difficulty == 'Makkelijk'
                                  ? AppColors.success
                                  : AppColors.warning,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessages() {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        ...AppState.messages.map(
          (msg) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.medium),
            child: _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.petrolLight,
                        radius: 16,
                        child: const Icon(
                          Icons.medical_services_rounded,
                          color: AppColors.petrol,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.small),
                      Text(
                        msg.sender,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        _formatTimestamp(msg.timestamp),
                        style: const TextStyle(
                          color: AppColors.textMid,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.medium),
                    decoration: BoxDecoration(
                      color: AppColors.petrolLight,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      msg.message,
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatTimestamp(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} min geleden';
    if (diff.inHours < 24) return '${diff.inHours}u geleden';
    return '${diff.inDays} dag(en) geleden';
  }
}

// ─────────────────────────────────────────────
// SETTINGS SCREEN
// ─────────────────────────────────────────────
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsEnabled = true;
  bool postureReminder = true;
  bool exerciseReminder = true;
  bool stretchReminder = false;
  bool darkTheme = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Instellingen')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.medium),
        children: [
          _SectionHeader('Notificaties'),
          _Card(
            child: Column(
              children: [
                _SwitchTile(
                  'Notificaties ontvangen',
                  notificationsEnabled,
                  Icons.notifications_rounded,
                  (v) => setState(() => notificationsEnabled = v),
                ),
                const Divider(height: 1),
                _SwitchTile(
                  'Zithouding herinnering',
                  postureReminder,
                  Icons.chair_rounded,
                  (v) => setState(() => postureReminder = v),
                ),
                const Divider(height: 1),
                _SwitchTile(
                  'Oefeningen herinnering',
                  exerciseReminder,
                  Icons.fitness_center_rounded,
                  (v) => setState(() => exerciseReminder = v),
                ),
                const Divider(height: 1),
                _SwitchTile(
                  'Stretch pauze',
                  stretchReminder,
                  Icons.self_improvement_rounded,
                  (v) => setState(() => stretchReminder = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          _SectionHeader('Preventie reminders'),
          _Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.schedule_rounded,
                    color: AppColors.petrol,
                  ),
                  title: const Text('Zithouding check'),
                  subtitle: const Text('Elk uur een herinnering'),
                  trailing: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Instellen',
                      style: TextStyle(color: AppColors.petrol),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.self_improvement_rounded,
                    color: AppColors.petrol,
                  ),
                  title: const Text('Stretch pauze'),
                  subtitle: const Text('Elke 90 minuten'),
                  trailing: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Instellen',
                      style: TextStyle(color: AppColors.petrol),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.medium),
          _SectionHeader('Profiel'),
          _Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.person_rounded,
                    color: AppColors.petrol,
                  ),
                  title: const Text('Profiel aanpassen'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.dark_mode_rounded,
                    color: AppColors.petrol,
                  ),
                  title: const Text('Donker thema (Demo)'),
                  trailing: Switch(
                    value: darkTheme,
                    activeColor: AppColors.petrol,
                    onChanged: (v) => setState(() => darkTheme = v),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE WIDGETS
// ─────────────────────────────────────────────
class _Card extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _Card({required this.child, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0A000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
            BoxShadow(
              color: Color(0x06000000),
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: child,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.small),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: AppColors.textMid,
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final String title;
  final bool value;
  final IconData icon;
  final ValueChanged<bool> onChanged;

  const _SwitchTile(this.title, this.value, this.icon, this.onChanged);

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title),
      secondary: Icon(icon, color: AppColors.petrol),
      value: value,
      activeColor: AppColors.petrol,
      onChanged: onChanged,
    );
  }
}

class _HealthDataTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _HealthDataTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(AppSpacing.medium),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: AppColors.textMid, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TagChip(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final String value;

  const _StatBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.petrol,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.textMid, fontSize: 12),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// MINI RING PAINTER
// ─────────────────────────────────────────────
class _MiniRingPainter extends CustomPainter {
  final double progress;
  final Color color;

  _MiniRingPainter(this.progress, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 4;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = color.withOpacity(0.15),
    );
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      -pi / 2,
      progress.clamp(0.0, 1.0) * 2 * pi,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..color = color
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_MiniRingPainter old) => old.progress != progress;
}

// ─────────────────────────────────────────────
// LINE CHART WIDGET
// ─────────────────────────────────────────────
class _LineChart extends StatelessWidget {
  final List<double> data;
  final Color color;
  final double maxY;

  const _LineChart({
    required this.data,
    required this.color,
    required this.maxY,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LineChartPainter(data: data, color: color, maxY: maxY),
      child: Container(),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> data;
  final Color color;
  final double maxY;

  _LineChartPainter({
    required this.data,
    required this.color,
    required this.maxY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withOpacity(0.25), color.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final dotBgPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = i / (data.length - 1) * size.width;
      final y = size.height - (data[i] / maxY * size.height);
      points.add(Offset(x, y));
    }

    // Fill
    final fillPath = Path()..moveTo(points.first.dx, size.height);
    for (final p in points) fillPath.lineTo(p.dx, p.dy);
    fillPath
      ..lineTo(points.last.dx, size.height)
      ..close();
    canvas.drawPath(fillPath, fillPaint);

    // Line
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final cp1 = Offset(
        (points[i - 1].dx + points[i].dx) / 2,
        points[i - 1].dy,
      );
      final cp2 = Offset((points[i - 1].dx + points[i].dx) / 2, points[i].dy);
      linePath.cubicTo(
        cp1.dx,
        cp1.dy,
        cp2.dx,
        cp2.dy,
        points[i].dx,
        points[i].dy,
      );
    }
    canvas.drawPath(linePath, linePaint);

    // Dots
    for (final p in points) {
      canvas.drawCircle(p, 4, dotBgPaint);
      canvas.drawCircle(p, 3, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_LineChartPainter old) => old.data != data;
}
