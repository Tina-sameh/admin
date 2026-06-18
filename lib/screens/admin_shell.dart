import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'approvals_screen.dart';
import 'doctors_screen.dart';

// ============================================================
// NeuraScan-style color palette (dark theme)
// ============================================================
class AppColors {
  // Backgrounds
  static const Color bgDeep    = Color(0xFF0A0E1A);   // outermost
  static const Color bgSidebar = Color(0xFF0D1321);   // sidebar
  static const Color bgCard    = Color(0xFF111828);   // cards / panels
  static const Color bgCardAlt = Color(0xFF141E2E);   // subtle alt card

  // Borders / dividers
  static const Color border    = Color(0xFF1A2A3A);

  // Primary accent  (NeuraScan cyan-blue)
  static const Color primary   = Color(0xFF26C6DA);   // main accent
  static const Color primaryDk = Color(0xFF1A8FA0);   // darker shade

  // Secondary accent
  static const Color secondary = Color(0xFF5C6BC0);

  // Semantic
  static const Color success   = Color(0xFF26A96C);
  static const Color warning   = Color(0xFFF39C12);
  static const Color danger    = Color(0xFFE53935);

  // Text
  static const Color textPrimary   = Color(0xFFECF0F1);
  static const Color textSecondary = Color(0xFF8899AA);
  static const Color textMuted     = Color(0xFF4A5568);

  // Nav active pill
  static const Color navActive = Color(0xFF1A3A4D);
}

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 0;
  bool _sidebarExpanded = true;

  final List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard_rounded,    label: 'Dashboard',     badge: null),
    _NavItem(icon: Icons.how_to_reg_rounded,   label: 'Registrations',   badge: '3'),
    _NavItem(icon: Icons.medical_services_rounded, label: 'Doctors',     badge: null),
  ];

  Widget _currentScreen() {
    switch (_selectedIndex) {
      case 0: return const DashboardScreen();
      case 1: return const ApprovalsScreen();
      case 2: return const DoctorsScreen();
      default: return const DashboardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.bgDeep,
        body: Row(
          children: [
            // ── Sidebar ──────────────────────────────────────
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              width: _sidebarExpanded ? 240 : 70,
              decoration: const BoxDecoration(
                color: AppColors.bgSidebar,
                border: Border(right: BorderSide(color: AppColors.border, width: 1)),
              ),
              child: Column(
                children: [
                  // Logo header
                  _SidebarHeader(expanded: _sidebarExpanded, onToggle: () {
                    setState(() => _sidebarExpanded = !_sidebarExpanded);
                  }),

                  const SizedBox(height: 8),

                  // Section label
                  if (_sidebarExpanded)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text('OVERVIEW', style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 10,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600,
                        )),
                      ),
                    ),

                  // Nav items
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      itemCount: _navItems.length,
                      itemBuilder: (context, index) {
                        final item = _navItems[index];
                        final isSelected = _selectedIndex == index;
                        return _NavTile(
                          item: item,
                          isSelected: isSelected,
                          expanded: _sidebarExpanded,
                          onTap: () => setState(() => _selectedIndex = index),
                        );
                      },
                    ),
                  ),

                  // Bottom user info
                  _SidebarFooter(expanded: _sidebarExpanded),
                ],
              ),
            ),

            // ── Main content ─────────────────────────────────
            Expanded(child: _currentScreen()),
          ],
        ),
      ),
    );
  }
}

// ─── Sidebar sub-widgets ────────────────────────────────────

class _SidebarHeader extends StatelessWidget {
  final bool expanded;
  final VoidCallback onToggle;
  const _SidebarHeader({required this.expanded, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          // Logo icon
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.local_hospital_rounded, color: Colors.white, size: 20),
          ),
          if (expanded) ...[
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Admin', style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    fontFamily: 'Cairo',
                  )),
                  Text('Admin Panel', style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 10,
                    fontFamily: 'Cairo',
                    letterSpacing: 0.5,
                  )),
                ],
              ),
            ),
          ],
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 28, height: 28,
              decoration: BoxDecoration(
                color: AppColors.bgCard,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                expanded ? Icons.chevron_right : Icons.chevron_left,
                color: AppColors.textSecondary,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  final _NavItem item;
  final bool isSelected;
  final bool expanded;
  final VoidCallback onTap;
  const _NavTile({
    required this.item, required this.isSelected,
    required this.expanded, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          hoverColor: AppColors.border.withOpacity(0.4),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: EdgeInsets.symmetric(
              horizontal: expanded ? 12 : 14,
              vertical: 11,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.navActive : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? AppColors.primary.withOpacity(0.25) : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: expanded ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      item.icon,
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      size: 20,
                    ),
                    if (item.badge != null)
                      Positioned(
                        top: -5, left: -5,
                        child: Container(
                          width: 15, height: 15,
                          decoration: BoxDecoration(
                            color: AppColors.danger,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(child: Text(
                            item.badge!,
                            style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                          )),
                        ),
                      ),
                  ],
                ),
                if (expanded) ...[
                  const SizedBox(width: 11),
                  Expanded(child: Text(
                    item.label,
                    style: TextStyle(
                      color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      fontSize: 13,
                      fontFamily: 'Cairo',
                    ),
                  )),
                  if (isSelected)
                    Container(
                      width: 6, height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarFooter extends StatelessWidget {
  final bool expanded;
  const _SidebarFooter({required this.expanded});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: expanded ? MainAxisAlignment.start : MainAxisAlignment.center,
        children: [
          Container(
            width: 34, height: 34,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: const Center(child: Text(
              'AD',
              style: TextStyle(fontSize: 11, color: AppColors.primary, fontFamily: 'Cairo', fontWeight: FontWeight.w700),
            )),
          ),
          if (expanded) ...[
            const SizedBox(width: 10),
            const Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Super Admin', style: TextStyle(color: AppColors.textPrimary, fontSize: 12, fontFamily: 'Cairo', fontWeight: FontWeight.w600)),
                Text('admin@clinic.com', style: TextStyle(color: AppColors.textMuted, fontSize: 10, fontFamily: 'Cairo')),
              ],
            )),
            const Icon(Icons.logout_rounded, color: AppColors.textMuted, size: 16),
          ],
        ],
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final String? badge;
  const _NavItem({required this.icon, required this.label, this.badge});
}

// ─── Shared TopBar (used by all screens) ────────────────────

class TopBar extends StatelessWidget {
  final String title;
  const TopBar({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.bgCard,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Text(title, style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            fontFamily: 'Cairo',
            color: AppColors.textPrimary,
          )),
          const Spacer(),
          // Search bar (NeuraScan style)
          Container(
            width: 220,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.bgDeep,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: const [
                SizedBox(width: 10),
                Icon(Icons.search, color: AppColors.textMuted, size: 17),
                SizedBox(width: 6),
                Text('Search...', style: TextStyle(color: AppColors.textMuted, fontSize: 12, fontFamily: 'Cairo')),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Notification bell
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: AppColors.bgDeep,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.notifications_outlined, color: AppColors.textSecondary, size: 18),
              ),
              Positioned(
                top: -3, left: -3,
                child: Container(
                  width: 14, height: 14,
                  decoration: BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                  child: const Center(child: Text('3', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold))),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(child: Text(
              'AD',
              style: TextStyle(fontSize: 12, color: Colors.white, fontFamily: 'Cairo', fontWeight: FontWeight.w700),
            )),
          ),
        ],
      ),
    );
  }
}
