import 'package:flutter/material.dart';

class AppColors {
  static const petrol = Color(0xFF00868F);
  static const petrolLight = Color(0xFFE0F4F5);
  static const petrolDark = Color(0xFF005F66);
  static const background = Color(0xFFF2F5F7);
  static const textDark = Color(0xFF1A2C34);
  static const textMid = Color(0xFF5A7178);
  static const success = Color(0xFF4CAF82);
  static const warning = Color(0xFFEF8C3A);
}

// ─────────────────────────────────────────────
// WEEKDOELEN STATE
// ─────────────────────────────────────────────
class WeekdoelenState {
  static double stappenDoel = 8000;
  static double activeMinutenDoel = 150;
  static int oefensessiesDoel = 3;

  // Huidige voortgang (dummy data)
  static double stappenHuidig = 35200;
  static double activeMinutenHuidig = 520;
  static int oefensessiesHuidig = 2;
  static double get stappenWeekDoel => stappenDoel * 7;
  static double get activeMinutenWeekDoel => activeMinutenDoel;
}

// ─────────────────────────────────────────────
// WEEKDOELEN SCREEN
// ─────────────────────────────────────────────
class WeekdoelenScreen extends StatefulWidget {
  const WeekdoelenScreen({Key? key}) : super(key: key);

  @override
  State<WeekdoelenScreen> createState() => _WeekdoelenScreenState();
}

class _WeekdoelenScreenState extends State<WeekdoelenScreen> {
  double _stappenDoel = WeekdoelenState.stappenDoel;
  double _activeMinutenDoel = WeekdoelenState.activeMinutenDoel;
  double _oefensessiesDoel = WeekdoelenState.oefensessiesDoel.toDouble();
  bool _opgeslagen = false;

  void _opslaan() {
    WeekdoelenState.stappenDoel = _stappenDoel;
    WeekdoelenState.activeMinutenDoel = _activeMinutenDoel;
    WeekdoelenState.oefensessiesDoel = _oefensessiesDoel.toInt();

    setState(() => _opgeslagen = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _opgeslagen = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        title: const Text(
          'Mijn Doelen',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.bedtime_outlined, color: AppColors.textMid),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_outlined, color: AppColors.textMid),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDoelInstellenCard(),
            const SizedBox(height: 16),
            _buildVoortgangCard(),
            const SizedBox(height: 16),
            _buildTipsCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildDoelInstellenCard() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Weekdoelen Instellen',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 20),

          // Stappendoel
          _buildSliderSection(
            label: 'Stappendoel (per dag)',
            value: _stappenDoel,
            min: 2000,
            max: 20000,
            divisions: 18,
            display: _stappenDoel.toInt().toString(),
            color: AppColors.petrol,
            onChanged: (v) => setState(() => _stappenDoel = v),
          ),
          const SizedBox(height: 20),

          // Actieve minuten
          _buildSliderSection(
            label: 'Actieve minuten (per week)',
            value: _activeMinutenDoel,
            min: 30,
            max: 500,
            divisions: 47,
            display: _activeMinutenDoel.toInt().toString(),
            color: AppColors.petrol,
            onChanged: (v) => setState(() => _activeMinutenDoel = v),
          ),
          const SizedBox(height: 20),

          // Oefensessies
          _buildSliderSection(
            label: 'Oefensessies (per week)',
            value: _oefensessiesDoel,
            min: 1,
            max: 7,
            divisions: 6,
            display: _oefensessiesDoel.toInt().toString(),
            color: AppColors.petrol,
            onChanged: (v) => setState(() => _oefensessiesDoel = v),
          ),
          const SizedBox(height: 24),

          // Opslaan knop
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: _opgeslagen ? AppColors.success : AppColors.petrol,
              boxShadow: [
                BoxShadow(
                  color: (_opgeslagen ? AppColors.success : AppColors.petrol)
                      .withOpacity(0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: _opslaan,
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _opgeslagen ? Icons.check_rounded : Icons.save_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _opgeslagen ? 'Opgeslagen!' : 'Doelen Opslaan',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderSection({
    required String label,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required String display,
    required Color color,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: const TextStyle(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 14)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                display,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text('Huidig', style: TextStyle(color: AppColors.textMid, fontSize: 11)),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            thumbColor: color,
            inactiveTrackColor: color.withOpacity(0.15),
            overlayColor: color.withOpacity(0.1),
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildVoortgangCard() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Voortgang deze week',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 16),
          _buildVoortgangRij(
            label: 'Stappen',
            huidig: WeekdoelenState.stappenHuidig,
            doel: WeekdoelenState.stappenWeekDoel,
            color: AppColors.petrol,
            formatHuidig: '${(WeekdoelenState.stappenHuidig / 1000).toStringAsFixed(1)}k',
            formatDoel: '${(WeekdoelenState.stappenWeekDoel / 1000).toStringAsFixed(0)}k',
          ),
          const SizedBox(height: 16),
          _buildVoortgangRij(
            label: 'Actieve minuten',
            huidig: WeekdoelenState.activeMinutenHuidig,
            doel: WeekdoelenState.activeMinutenWeekDoel,
            color: AppColors.warning,
            formatHuidig: '${WeekdoelenState.activeMinutenHuidig.toInt()}',
            formatDoel: '${WeekdoelenState.activeMinutenWeekDoel.toInt()}',
          ),
          const SizedBox(height: 16),
          _buildOefensessiesRij(),
        ],
      ),
    );
  }

  Widget _buildVoortgangRij({
    required String label,
    required double huidig,
    required double doel,
    required Color color,
    required String formatHuidig,
    required String formatDoel,
  }) {
    final progress = (huidig / doel).clamp(0.0, 1.0);
    final percentage = (progress * 100).toInt();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: const TextStyle(
                    color: AppColors.textDark, fontWeight: FontWeight.w500)),
            Text(
              '$formatHuidig / $formatDoel',
              style: const TextStyle(color: AppColors.textMid, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 10,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          '$percentage% van weekdoel',
          style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildOefensessiesRij() {
    final huidig = WeekdoelenState.oefensessiesHuidig;
    final doel = WeekdoelenState.oefensessiesDoel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Oefensessies',
                style: TextStyle(
                    color: AppColors.textDark, fontWeight: FontWeight.w500)),
            Text('$huidig / $doel sessies',
                style: const TextStyle(color: AppColors.textMid, fontSize: 13)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: List.generate(doel, (i) {
            final voltooid = i < huidig;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: voltooid ? AppColors.success : AppColors.success.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.fitness_center_rounded,
                  color: voltooid ? Colors.white : AppColors.success.withOpacity(0.4),
                  size: 18,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 4),
        Text(
          '${(huidig / doel * 100).toInt()}% van weekdoel',
          style: const TextStyle(
              color: AppColors.success, fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildTipsCard() {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.petrolLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.lightbulb_rounded, color: AppColors.petrol, size: 18),
              ),
              const SizedBox(width: 10),
              const Text(
                'Tips voor uw doelen',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildTip('De WHO adviseert 150 min. matige beweging per week.'),
          _buildTip('Verdeel oefensessies over de week voor beter herstel.'),
          _buildTip('Begin met haalbare doelen en bouw langzaam op.'),
        ],
      ),
    );
  }

  Widget _buildTip(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: AppColors.petrol, fontWeight: FontWeight.bold)),
          Expanded(
            child: Text(text, style: const TextStyle(color: AppColors.textMid, fontSize: 13, height: 1.4)),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE CARD
// ─────────────────────────────────────────────
class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(0, 2)),
          BoxShadow(color: Color(0x06000000), blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }
}