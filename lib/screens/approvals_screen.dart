import 'package:flutter/material.dart';
import '../models/doctor.dart';
import 'admin_shell.dart';

class ApprovalsScreen extends StatefulWidget {
  const ApprovalsScreen({super.key});

  @override
  State<ApprovalsScreen> createState() => _ApprovalsScreenState();
}

class _ApprovalsScreenState extends State<ApprovalsScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  DoctorRegistration? _selectedDoctor;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  List<DoctorRegistration> get pending  => mockDoctors.where((d) => d.status == DoctorStatus.pending).toList();
  List<DoctorRegistration> get approved => mockDoctors.where((d) => d.status == DoctorStatus.approved).toList();
  List<DoctorRegistration> get rejected => mockDoctors.where((d) => d.status == DoctorStatus.rejected).toList();

  void _approve(DoctorRegistration doc) {
    setState(() { doc.status = DoctorStatus.approved; _selectedDoctor = null; });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('${doc.name} has been approved', style: const TextStyle(fontFamily: 'Cairo')),
      backgroundColor: AppColors.success,
      behavior: SnackBarBehavior.floating,
    ));
  }

  void _reject(DoctorRegistration doc) {
    setState(() { doc.status = DoctorStatus.rejected; _selectedDoctor = null; });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('${doc.name} has been rejected', style: const TextStyle(fontFamily: 'Cairo')),
      backgroundColor: AppColors.danger,
      behavior: SnackBarBehavior.floating,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TopBar(title: 'Registrations'),
        Expanded(
          child: Row(
            children: [
              _selectedDoctor != null
                  ? SizedBox(width: 380, child: _buildListPanel())
                  : Expanded(child: _buildListPanel()),
              if (_selectedDoctor != null) ...[
                Container(width: 1, color: AppColors.border),
                Expanded(child: _buildDetailPanel(_selectedDoctor!)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListPanel() {
    return Column(
      children: [
        Container(
          color: AppColors.bgCard,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TabBar(
            controller: _tabController,
            labelStyle: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.w600, fontSize: 13),
            unselectedLabelStyle: const TextStyle(fontFamily: 'Cairo', fontSize: 13),
            indicatorColor: AppColors.primary,
            indicatorWeight: 2,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textMuted,
            tabs: [
              Tab(text: 'Pending (${pending.length})'),
              Tab(text: 'Approved (${approved.length})'),
              Tab(text: 'Rejected (${rejected.length})'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _DoctorList(doctors: pending,  onTap: (d) => setState(() => _selectedDoctor = d), selected: _selectedDoctor),
              _DoctorList(doctors: approved, onTap: (d) => setState(() => _selectedDoctor = d), selected: _selectedDoctor),
              _DoctorList(doctors: rejected, onTap: (d) => setState(() => _selectedDoctor = d), selected: _selectedDoctor),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailPanel(DoctorRegistration doc) {
    return Container(
      color: AppColors.bgDeep,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Text('Doctor Details', style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700,
                fontFamily: 'Cairo', color: AppColors.textPrimary,
              )),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => _selectedDoctor = null),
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
            const SizedBox(height: 20),

            // Profile card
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
                  fontSize: 16, fontWeight: FontWeight.w700,
                  fontFamily: 'Cairo', color: AppColors.textPrimary,
                )),
                const SizedBox(height: 6),
                _StatusBadge(status: doc.status),
                const SizedBox(height: 16),
                Divider(color: AppColors.border),
                const SizedBox(height: 10),
                _InfoRow(icon: Icons.local_hospital_rounded, label: 'Hospital',    value: doc.hospital),
                _InfoRow(icon: Icons.badge_rounded,          label: 'License No.', value: doc.licenseNumber),
                _InfoRow(icon: Icons.email_rounded,          label: 'Email',       value: doc.email),
                _InfoRow(icon: Icons.phone_rounded,          label: 'Phone',       value: doc.phone),
                _InfoRow(icon: Icons.access_time_rounded,    label: 'Registered',  value: _formatDate(doc.registeredAt)),
              ]),
            ),

            // Action buttons
            if (doc.status == DoctorStatus.pending) ...[
              const SizedBox(height: 20),
              Row(children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showRejectDialog(doc),
                    icon: const Icon(Icons.cancel_outlined, color: AppColors.danger, size: 18),
                    label: const Text('Reject', style: TextStyle(
                      color: AppColors.danger, fontFamily: 'Cairo', fontWeight: FontWeight.w600,
                    )),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.danger),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _approve(doc),
                    icon: const Icon(Icons.check_circle_outline, color: Colors.white, size: 18),
                    label: const Text('Approve', style: TextStyle(
                      color: Colors.white, fontFamily: 'Cairo', fontWeight: FontWeight.w600,
                    )),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      elevation: 0,
                    ),
                  ),
                ),
              ]),
            ],
          ],
        ),
      ),
    );
  }

  void _showRejectDialog(DoctorRegistration doc) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: AppColors.bgCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Reject Request', style: TextStyle(fontFamily: 'Cairo', color: AppColors.textPrimary)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Are you sure you want to reject ${doc.name}\'s request?', style: const TextStyle(fontFamily: 'Cairo', color: AppColors.textSecondary)),
              const SizedBox(height: 12),
              TextField(
                maxLines: 3,
                style: const TextStyle(fontFamily: 'Cairo', color: AppColors.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Reason for rejection (optional)',
                  hintStyle: const TextStyle(fontFamily: 'Cairo', color: AppColors.textMuted),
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
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(fontFamily: 'Cairo', color: AppColors.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () { Navigator.pop(ctx); _reject(doc); },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger, elevation: 0),
              child: const Text('Confirm Rejection', style: TextStyle(color: Colors.white, fontFamily: 'Cairo')),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes} mins ago';
    if (diff.inHours < 24)   return '${diff.inHours} hours ago';
    return '${diff.inDays} days ago';
  }
}

// ─── Doctor list widget ─────────────────────────────────────

class _DoctorList extends StatelessWidget {
  final List<DoctorRegistration> doctors;
  final Function(DoctorRegistration) onTap;
  final DoctorRegistration? selected;
  const _DoctorList({required this.doctors, required this.onTap, this.selected});

  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) {
      return Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_rounded, size: 60, color: AppColors.textMuted.withOpacity(0.3)),
          const SizedBox(height: 12),
          const Text('No requests found', style: TextStyle(color: AppColors.textMuted, fontFamily: 'Cairo')),
        ],
      ));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: doctors.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (ctx, i) {
        final doc = doctors[i];
        final isSelected = selected?.id == doc.id;
        return Material(
          color: isSelected ? AppColors.navActive : AppColors.bgCard,
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => onTap(doc),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary.withOpacity(0.5) : AppColors.border,
                ),
              ),
              child: Row(children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isSelected
                          ? [AppColors.primary, AppColors.secondary]
                          : [AppColors.primary.withOpacity(0.3), AppColors.secondary.withOpacity(0.3)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(child: Text(doc.avatarInitials, style: TextStyle(
                    fontSize: 13,
                    color: isSelected ? Colors.white : AppColors.primary,
                    fontFamily: 'Cairo', fontWeight: FontWeight.w700,
                  ))),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(doc.name, style: TextStyle(
                  fontWeight: FontWeight.w600, fontSize: 13,
                  fontFamily: 'Cairo',
                  color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                ))),
                if (doc.status == DoctorStatus.pending)
                  Container(
                    width: 8, height: 8,
                    decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle),
                  ),
              ]),
            ),
          ),
        );
      },
    );
  }
}

// ─── Shared sub-widgets ─────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final DoctorStatus status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      DoctorStatus.pending  => ('Pending',  AppColors.warning),
      DoctorStatus.approved => ('Approved', AppColors.success),
      DoctorStatus.rejected => ('Rejected', AppColors.danger),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(label, style: TextStyle(
        color: color, fontSize: 12, fontWeight: FontWeight.w600, fontFamily: 'Cairo',
      )),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(children: [
        Icon(icon, size: 15, color: AppColors.primary),
        const SizedBox(width: 10),
        Text('$label: ', style: const TextStyle(
          color: AppColors.textMuted, fontSize: 12, fontFamily: 'Cairo',
        )),
        Expanded(child: Text(value, style: const TextStyle(
          fontWeight: FontWeight.w500, fontSize: 12,
          fontFamily: 'Cairo', color: AppColors.textSecondary,
        ))),
      ]),
    );
  }
}