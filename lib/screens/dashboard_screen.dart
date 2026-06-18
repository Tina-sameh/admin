import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'admin_shell.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TopBar(title: 'Dashboard'),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildKpiRow(),
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _AppointmentsChart()),
                    const SizedBox(width: 16),
                    Expanded(flex: 2, child: _SpecialtyPieChart()),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _DoctorStatusCard()),
                    const SizedBox(width: 16),
                    Expanded(flex: 3, child: _RecentActivityCard()),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKpiRow() {
    final kpis = [
      _KpiData(
        'Total Doctors',
        '48',
        Icons.medical_services_rounded,
        AppColors.primary,
        '+5 this month',
        Colors.blue.shade900.withOpacity(0.0),
      ),
      _KpiData(
        'Registered Patients',
        '1,284',
        Icons.people_rounded,
        AppColors.success,
        '+127 this month',
        Colors.green.shade900.withOpacity(0.0),
      ),
      _KpiData(
        'Model Version',
        'v1.0',
        Icons.auto_awesome_rounded,
        AppColors.secondary,
        'Currently active',
        Colors.purple.shade900.withOpacity(0.0),
      ),
      _KpiData(
        'Pending Requests',
        '3',
        Icons.pending_actions_rounded,
        AppColors.danger,
        'Needs review',
        Colors.red.shade900.withOpacity(0.0),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300,
        mainAxisExtent: 128,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: kpis.length,
      itemBuilder: (ctx, i) => _KpiCard(data: kpis[i]),
    );
  }
}

class _KpiData {
  final String label, value, subtitle;
  final IconData icon;
  final Color color, bg;

  const _KpiData(
    this.label,
    this.value,
    this.icon,
    this.color,
    this.subtitle,
    this.bg,
  );
}

class _KpiCard extends StatelessWidget {
  final _KpiData data;

  const _KpiCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        // top colored line like NeuraScan
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top line accent (NeuraScan style)
          Container(
            height: 3,
            width: 40,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: data.color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.label,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                        fontFamily: 'Cairo',
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data.value,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                        fontFamily: 'Cairo',
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      data.subtitle,
                      style: TextStyle(
                        fontSize: 10,
                        color: data.color,
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: data.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(data.icon, color: data.color, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Weekly appointments bar chart ────────────────────────────

class _AppointmentsChart extends StatelessWidget {
  const _AppointmentsChart();

  final List<_BarData> data = const [
    _BarData('Sat', 45, 30),
    _BarData('Sun', 62, 45),
    _BarData('Mon', 78, 55),
    _BarData('Tue', 55, 40),
    _BarData('Wed', 90, 70),
    _BarData('Thu', 68, 50),
    _BarData('Fri', 35, 25),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Weekly Appointments',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  fontFamily: 'Cairo',
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              _Legend(color: AppColors.primary, label: 'Booked'),
              const SizedBox(width: 14),
              _Legend(color: AppColors.secondary, label: 'Completed'),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 170,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data
                  .map(
                    (d) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Flexible(
                                    flex: d.booked,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppColors.primary,
                                            AppColors.primaryDk,
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(5),
                                            ),
                                      ),
                                      margin: const EdgeInsets.only(bottom: 2),
                                    ),
                                  ),
                                  Flexible(
                                    flex: d.completed,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColors.secondary.withOpacity(
                                          0.45,
                                        ),
                                        borderRadius: BorderRadius.circular(3),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              d.day,
                              style: const TextStyle(
                                fontSize: 9,
                                color: AppColors.textMuted,
                                fontFamily: 'Cairo',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _BarData {
  final String day;
  final int booked, completed;

  const _BarData(this.day, this.booked, this.completed);
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;

  const _Legend({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
            fontFamily: 'Cairo',
          ),
        ),
      ],
    );
  }
}

// ── Specialty donut chart ────────────────────────────────────

class _SpecialtyPieChart extends StatelessWidget {
  const _SpecialtyPieChart();

  @override
  Widget build(BuildContext context) {
    final slices = [
      _PieSlice('Internal Med.', 0.28, AppColors.primary),
      _PieSlice('Pediatrics', 0.22, AppColors.secondary),
      _PieSlice('Surgery', 0.18, const Color(0xFF26A96C)),
      _PieSlice('Ophthalmology', 0.15, AppColors.warning),
      _PieSlice('Other', 0.17, AppColors.danger),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Medical Specialties',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              fontFamily: 'Cairo',
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: CustomPaint(
              painter: _PieChartPainter(slices),
              size: Size.infinite,
            ),
          ),
          const SizedBox(height: 14),
          ...slices.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: s.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      s.label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'Cairo',
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  Text(
                    '${(s.value * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 12,
                      color: s.color,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PieSlice {
  final String label;
  final double value;
  final Color color;

  const _PieSlice(this.label, this.value, this.color);
}

class _PieChartPainter extends CustomPainter {
  final List<_PieSlice> slices;

  const _PieChartPainter(this.slices);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 6;
    double startAngle = -math.pi / 2;

    for (final slice in slices) {
      final sweepAngle = slice.value * 2 * math.pi;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        Paint()
          ..color = slice.color
          ..style = PaintingStyle.fill,
      );
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        Paint()
          ..color = AppColors.bgCard
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      startAngle += sweepAngle;
    }

    // center hole
    canvas.drawCircle(center, radius * 0.52, Paint()..color = AppColors.bgCard);

    final span = TextSpan(
      text: '48\ndoctors',
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        fontFamily: 'Cairo',
      ),
    );
    final tp = TextPainter(
      text: span,
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_) => false;
}

// ── Doctor status card ────────────────────────────────────────

class _DoctorStatusCard extends StatelessWidget {
  const _DoctorStatusCard();

  @override
  Widget build(BuildContext context) {
    final stats = [
      ('Approved', 38, AppColors.success),
      ('Pending', 3, AppColors.warning),
      ('Rejected', 7, AppColors.danger),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Doctor Status',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              fontFamily: 'Cairo',
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 18),
          ...stats.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        s.$1,
                        style: const TextStyle(
                          fontSize: 13,
                          fontFamily: 'Cairo',
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${s.$2}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: s.$3,
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: s.$2 / 48,
                      backgroundColor: s.$3.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation(s.$3),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Recent activity card ──────────────────────────────────────

class _RecentActivityCard extends StatelessWidget {
  const _RecentActivityCard();

  @override
  Widget build(BuildContext context) {
    final activities = [
      _Activity(
        'Dr. Ahmed Mohamed registered a new account',
        '2 mins ago',
        Icons.person_add_rounded,
        AppColors.primary,
      ),
      _Activity(
        'Dr. Khaled Abd El-Rahman was approved',
        '1 hour ago',
        Icons.check_circle_rounded,
        AppColors.success,
      ),
      _Activity(
        'A new patient joined the platform',
        '2 hours ago',
        Icons.personal_injury_rounded,
        AppColors.secondary,
      ),
      _Activity(
        'Dr. Sara Youssef completed 20 appointments',
        '3 hours ago',
        Icons.star_rounded,
        AppColors.warning,
      ),
      _Activity(
        'Dr. Mahmoud Reda\'s request was rejected',
        'Yesterday',
        Icons.cancel_rounded,
        AppColors.danger,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Recent Activity',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  fontFamily: 'Cairo',
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'Refresh',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...activities.map(
            (a) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: a.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(a.icon, color: a.color, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      a.text,
                      style: const TextStyle(
                        fontSize: 13,
                        fontFamily: 'Cairo',
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  Text(
                    a.time,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textMuted,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Activity {
  final String text, time;
  final IconData icon;
  final Color color;

  const _Activity(this.text, this.time, this.icon, this.color);
}
