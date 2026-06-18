import 'package:flutter/material.dart';
import '../models/doctor.dart';
import 'admin_shell.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  String _search = '';
  DoctorRegistration? _selected;

  List<DoctorRegistration> get approved =>
      mockDoctors.where((d) => d.status == DoctorStatus.approved).toList();

  List<DoctorRegistration> get filtered => approved.where((d) {
        return _search.isEmpty || d.name.contains(_search);
      }).toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TopBar(title: 'Doctors'),
        Expanded(
          child: Row(
            children: [
              Expanded(child: _buildList()),
              if (_selected != null) ...[
                Container(width: 1, color: AppColors.border),
                SizedBox(width: 360, child: _buildDetail(_selected!)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildList() {
    return Column(
      children: [
        // Search bar only (no specialty filter)
        Container(
          color: AppColors.bgCard,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: TextField(
            style: const TextStyle(color: AppColors.textPrimary, fontFamily: 'Cairo', fontSize: 13),
            onChanged: (v) => setState(() => _search = v),
            decoration: InputDecoration(
              hintText: 'Search by name...',
              hintStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 13, color: AppColors.textMuted),
              prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.textMuted),
              filled: true,
              fillColor: AppColors.bgDeep,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
        // Count row
        Container(
          color: AppColors.bgDeep,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(children: [
            Text('${filtered.length} doctors', style: const TextStyle(
              fontSize: 12, color: AppColors.textMuted, fontFamily: 'Cairo',
            )),
          ]),
        ),
        // Grid
        Expanded(
          child: filtered.isEmpty
              ? Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.search_off_rounded, size: 60, color: AppColors.textMuted.withOpacity(0.4)),
                    const SizedBox(height: 12),
                    const Text('No results found', style: TextStyle(color: AppColors.textMuted, fontFamily: 'Cairo')),
                  ],
                ))
              : GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 260,
                    mainAxisExtent: 160,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) => _DoctorCard(
                    doc: filtered[i],
                    onTap: () => setState(() => _selected = filtered[i]),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildDetail(DoctorRegistration doc) {
    return Container(
      color: AppColors.bgDeep,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Text('Doctor Profile', style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w700,
                fontFamily: 'Cairo', color: AppColors.textPrimary,
              )),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => _selected = null),
                child: Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.close, size: 15, color: AppColors.textSecondary),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(children: [
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.secondary],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(child: Text(doc.avatarInitials, style: const TextStyle(
                    fontSize: 20, color: Colors.white, fontFamily: 'Cairo', fontWeight: FontWeight.w700,
                  ))),
                ),
                const SizedBox(height: 10),
                Text(doc.name, style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo', color: AppColors.textPrimary,
                )),
                const SizedBox(height: 14),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  _MiniStat('Appointments', '128'),
                  _MiniStat('Rating', '4.8 ⭐'),
                ]),
                const SizedBox(height: 14),
                Divider(color: AppColors.border),
                const SizedBox(height: 6),
                _InfoRowSmall(Icons.local_hospital_rounded, doc.hospital),
                _InfoRowSmall(Icons.badge_rounded, doc.licenseNumber),
                _InfoRowSmall(Icons.email_rounded, doc.email),
                _InfoRowSmall(Icons.phone_rounded, doc.phone),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final DoctorRegistration doc;
  final VoidCallback onTap;
  const _DoctorCard({required this.doc, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.bgCard,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        hoverColor: AppColors.primary.withOpacity(0.05),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(child: Text(doc.avatarInitials, style: const TextStyle(
                  fontSize: 16, color: Colors.white, fontFamily: 'Cairo', fontWeight: FontWeight.w700,
                ))),
              ),
              const SizedBox(height: 10),
              Text(doc.name,
                textAlign: TextAlign.center,
                maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13,
                  fontFamily: 'Cairo', color: AppColors.textPrimary,
                )),
              const SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.star, size: 12, color: AppColors.warning),
                const SizedBox(width: 3),
                const Text('4.8', style: TextStyle(fontSize: 11, fontFamily: 'Cairo', color: AppColors.textSecondary)),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label, value;
  const _MiniStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value, style: const TextStyle(
        fontWeight: FontWeight.w700, fontSize: 14,
        fontFamily: 'Cairo', color: AppColors.primary,
      )),
      Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textMuted, fontFamily: 'Cairo')),
    ]);
  }
}

class _InfoRowSmall extends StatelessWidget {
  final IconData icon;
  final String value;
  const _InfoRowSmall(this.icon, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        Icon(icon, size: 14, color: AppColors.textMuted),
        const SizedBox(width: 8),
        Expanded(child: Text(value, style: const TextStyle(
          fontSize: 12, fontFamily: 'Cairo', color: AppColors.textSecondary,
        ))),
      ]),
    );
  }
}
