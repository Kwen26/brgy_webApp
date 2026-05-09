import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'login_screen.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  // ── Design tokens ──────────────────────────────────────────────────────────
  static const _primaryBlue = Color(0xFF2F6BBA);
  static const _bgColor = Color(0xFFF0F0EB);
  static const _cardColor = Colors.white;
  static const _borderColor = Color(0xFFE0E0D8);
  static const _mutedText = Color(0xFF6B7280);
  static const _textColor = Color(0xFF1A1A2E);
  static const _successGreen = Color(0xFF16A34A);
  static const _warningAmber = Color(0xFFD97706);
  static const _infoTeal = Color(0xFF0E7490);
  static const _dangerRed = Color(0xFFDC2626);

  int _selectedIndex = 0;
  bool _sidebarExpanded = true;
  late AnimationController _animCtrl;
  late Animation<double> _fadeAnim;

  final _navItems = const [
    _NavItem(icon: Icons.dashboard_rounded, label: 'Dashboard'),
    _NavItem(icon: Icons.people_alt_rounded, label: 'Residents'),
    _NavItem(icon: Icons.manage_accounts_rounded, label: 'Staff & Users'),
    _NavItem(icon: Icons.description_rounded, label: 'Certificates'),
    _NavItem(icon: Icons.gavel_rounded, label: 'Blotter'),
    _NavItem(icon: Icons.event_note_rounded, label: 'Clearance'),
    _NavItem(icon: Icons.bar_chart_rounded, label: 'Reports'),
    _NavItem(icon: Icons.settings_rounded, label: 'Settings'),
  ];

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fadeAnim = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sign Out',
            style: TextStyle(fontWeight: FontWeight.w700, color: _textColor)),
        content: const Text('Are you sure you want to sign out?',
            style: TextStyle(color: _mutedText)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: _mutedText)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _primaryBlue,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Sign Out', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      await AuthService.signOut();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: Row(
        children: [
          _buildSidebar(),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: _buildBody(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Sidebar ────────────────────────────────────────────────────────────────
  Widget _buildSidebar() {
    final width = _sidebarExpanded ? 230.0 : 70.0;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      width: width,
      decoration: const BoxDecoration(
        color: _cardColor,
        border: Border(right: BorderSide(color: _borderColor, width: 1)),
        boxShadow: [BoxShadow(color: Color(0x0A000000), blurRadius: 8, offset: Offset(2, 0))],
      ),
      child: Column(
        children: [
          // Logo
          Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: _borderColor, width: 1)),
            ),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft, end: Alignment.bottomRight,
                      colors: [Color(0xFF3A7BD5), Color(0xFF2056A8)],
                    ),
                    boxShadow: [BoxShadow(color: _primaryBlue.withOpacity(0.25), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: const Center(
                    child: Text('B', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                  ),
                ),
                if (_sidebarExpanded) ...[
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Brgy Cabad', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: _textColor), overflow: TextOverflow.ellipsis),
                        Text('Admin Portal', style: TextStyle(fontSize: 10.5, color: _mutedText)),
                      ],
                    ),
                  ),
                ],
                IconButton(
                  icon: Icon(
                    _sidebarExpanded ? Icons.chevron_left_rounded : Icons.chevron_right_rounded,
                    color: _mutedText, size: 20,
                  ),
                  onPressed: () => setState(() => _sidebarExpanded = !_sidebarExpanded),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
          // Nav
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Column(
                children: List.generate(_navItems.length, _buildNavItem),
              ),
            ),
          ),
          // Sign out
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
            child: _buildNavBtn(Icons.logout_rounded, 'Sign Out', Colors.red.shade400, _signOut),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final item = _navItems[index];
    final isActive = _selectedIndex == index;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => setState(() => _selectedIndex = index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: EdgeInsets.symmetric(
              horizontal: _sidebarExpanded ? 12 : 0, vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? _primaryBlue.withOpacity(0.10) : null,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isActive ? _primaryBlue.withOpacity(0.25) : Colors.transparent, width: 1),
            ),
            child: Row(
              mainAxisAlignment: _sidebarExpanded ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 19, color: isActive ? _primaryBlue : _mutedText),
                if (_sidebarExpanded) ...[
                  const SizedBox(width: 10),
                  Text(item.label, style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive ? _primaryBlue : _mutedText,
                  )),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavBtn(IconData icon, String label, Color color, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: _sidebarExpanded ? 12 : 0, vertical: 10),
          child: Row(
            mainAxisAlignment: _sidebarExpanded ? MainAxisAlignment.start : MainAxisAlignment.center,
            children: [
              Icon(icon, size: 19, color: color),
              if (_sidebarExpanded) ...[
                const SizedBox(width: 10),
                Text(label, style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500, color: color)),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // ── Top Bar ────────────────────────────────────────────────────────────────
  Widget _buildTopBar() {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: _cardColor,
        border: Border(bottom: BorderSide(color: _borderColor, width: 1)),
      ),
      child: Row(
        children: [
          // Breadcrumb
          Row(children: [
            const Text('Admin', style: TextStyle(fontSize: 13, color: _mutedText)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: Icon(Icons.chevron_right_rounded, size: 16, color: _mutedText),
            ),
            Text(_navItems[_selectedIndex].label,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
          ]),
          const Spacer(),
          // Search
          Container(
            width: 220, height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F3),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: _borderColor, width: 1.5),
            ),
            child: Row(
              children: const [
                SizedBox(width: 10),
                Icon(Icons.search_rounded, size: 16, color: _mutedText),
                SizedBox(width: 6),
                Expanded(
                  child: TextField(
                    style: TextStyle(fontSize: 13.5, color: _textColor),
                    decoration: InputDecoration(
                      hintText: 'Search anything...',
                      hintStyle: TextStyle(color: Color(0xFFB0B0B8), fontSize: 13.5),
                      border: InputBorder.none, isDense: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Notification
          _iconBtn(Icons.notifications_outlined, badge: true),
          const SizedBox(width: 8),
          // Admin badge + avatar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _primaryBlue.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _primaryBlue.withOpacity(0.20), width: 1),
            ),
            child: Row(children: [
              Container(
                width: 24, height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(colors: [Color(0xFF3A7BD5), Color(0xFF2056A8)]),
                ),
                child: const Center(child: Text('A', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
              ),
              const SizedBox(width: 7),
              const Text('Admin', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: _primaryBlue)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon, {bool badge = false}) {
    return Stack(children: [
      Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F3),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: _borderColor, width: 1.5),
        ),
        child: Icon(icon, size: 18, color: _mutedText),
      ),
      if (badge)
        Positioned(
          right: 6, top: 6,
          child: Container(width: 8, height: 8,
              decoration: const BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle)),
        ),
    ]);
  }

  // ── Body ───────────────────────────────────────────────────────────────────
  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0: return _buildDashboardTab();
      default: return _buildPlaceholder(_navItems[_selectedIndex].label);
    }
  }

  // ── Dashboard Tab ──────────────────────────────────────────────────────────
  Widget _buildDashboardTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeBanner(),
          const SizedBox(height: 22),
          _buildStatCards(),
          const SizedBox(height: 22),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: _buildRecentActivity()),
              const SizedBox(width: 16),
              Expanded(flex: 2, child: _buildAdminPanel()),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: _buildStaffList()),
              const SizedBox(width: 16),
              Expanded(flex: 3, child: _buildSystemStatus()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeBanner() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft, end: Alignment.bottomRight,
          colors: [Color(0xFF1D4F94), Color(0xFF3A7BD5)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: _primaryBlue.withOpacity(0.28), blurRadius: 24, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Welcome back, Administrator 👋',
                    style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('Barangay Cabad  ·  Cebu City  ·  ${_todayDate()}',
                    style: TextStyle(color: Colors.white.withOpacity(0.80), fontSize: 13)),
                const SizedBox(height: 14),
                Row(children: [
                  _bannerBadge(Icons.people_alt_rounded, '3,284 Residents'),
                  const SizedBox(width: 10),
                  _bannerBadge(Icons.manage_accounts_rounded, '6 Staff Active'),
                ]),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withOpacity(0.22), width: 1),
            ),
            child: Column(children: [
              const Icon(Icons.shield_rounded, color: Colors.white, size: 28),
              const SizedBox(height: 4),
              const Text('Admin', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _bannerBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white.withOpacity(0.25), width: 1),
      ),
      child: Row(children: [
        Icon(icon, color: Colors.white, size: 13),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
      ]),
    );
  }

  String _todayDate() {
    final now = DateTime.now();
    const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  // ── Stat Cards ─────────────────────────────────────────────────────────────
  Widget _buildStatCards() {
    final stats = [
      _StatData('Total Residents', '3,284', Icons.people_alt_rounded, _primaryBlue, '+12 this month', '+0.4%'),
      _StatData('Docs Issued Today', '23', Icons.description_rounded, _successGreen, 'Certificates & clearance', '+8%'),
      _StatData('Pending Requests', '11', Icons.pending_actions_rounded, _warningAmber, 'Awaiting action', '-3'),
      _StatData('Active Blotter', '5', Icons.gavel_rounded, _dangerRed, 'Open cases', '2 new'),
      _StatData('Registered Staff', '6', Icons.manage_accounts_rounded, _infoTeal, 'System users', 'All active'),
      _StatData('Monthly Revenue', '₱18,400', Icons.payments_rounded, _successGreen, 'Doc fees collected', '+12%'),
    ];
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      childAspectRatio: 2.0,
      children: stats.map(_buildStatCard).toList(),
    );
  }

  Widget _buildStatCard(_StatData s) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderColor, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(s.label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: _mutedText), overflow: TextOverflow.ellipsis)),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(color: s.color.withOpacity(0.10), borderRadius: BorderRadius.circular(8)),
                child: Icon(s.icon, size: 14, color: s.color),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(s.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: _textColor)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(color: s.color.withOpacity(0.10), borderRadius: BorderRadius.circular(6)),
                child: Text(s.trend, style: TextStyle(fontSize: 11, color: s.color, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          Text(s.sub, style: const TextStyle(fontSize: 11, color: _mutedText)),
        ],
      ),
    );
  }

  // ── Recent Activity ────────────────────────────────────────────────────────
  Widget _buildRecentActivity() {
    final items = [
      _ActivityItem('Certificate of Residency issued', 'Juan dela Cruz  ·  by Staff: Maria', '10:32 AM', Icons.description_rounded, _primaryBlue),
      _ActivityItem('Barangay Clearance approved', 'Ana Flores  ·  by Staff: Carlo', '10:15 AM', Icons.event_note_rounded, _successGreen),
      _ActivityItem('New blotter filed', 'Pedro vs. Santos  ·  Case #2024-005', '9:50 AM', Icons.gavel_rounded, _dangerRed),
      _ActivityItem('New resident registered', 'Liza Mendoza  ·  Purok 4', '9:30 AM', Icons.person_add_alt_rounded, _infoTeal),
      _ActivityItem('Indigency cert. issued', 'Roberto Cruz  ·  by Staff: Ana', '9:10 AM', Icons.description_rounded, _primaryBlue),
      _ActivityItem('Staff account created', 'New user: jdelacruz  ·  Role: Staff', 'Yesterday', Icons.manage_accounts_rounded, _warningAmber),
    ];
    return _card(
      title: 'Recent Activity',
      action: 'View all',
      child: Column(children: items.map(_buildActivityRow).toList()),
    );
  }

  Widget _buildActivityRow(_ActivityItem item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(children: [
        Container(
          width: 34, height: 34,
          decoration: BoxDecoration(color: item.color.withOpacity(0.10), borderRadius: BorderRadius.circular(9)),
          child: Icon(item.icon, size: 16, color: item.color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
            Text(item.name, style: const TextStyle(fontSize: 11.5, color: _mutedText)),
          ]),
        ),
        Text(item.time, style: const TextStyle(fontSize: 11, color: _mutedText)),
      ]),
    );
  }

  // ── Admin Quick Panel ──────────────────────────────────────────────────────
  Widget _buildAdminPanel() {
    final actions = [
      _QuickAction('Add New Resident', Icons.person_add_alt_rounded, _primaryBlue),
      _QuickAction('Create Staff Account', Icons.manage_accounts_rounded, _infoTeal),
      _QuickAction('Issue Certificate', Icons.description_rounded, _successGreen),
      _QuickAction('View Blotter Cases', Icons.gavel_rounded, _dangerRed),
      _QuickAction('Generate Report', Icons.bar_chart_rounded, _warningAmber),
    ];
    return _card(
      title: 'Admin Actions',
      child: Column(children: actions.map(_buildQuickAction).toList()),
    );
  }

  Widget _buildQuickAction(_QuickAction qa) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: qa.color.withOpacity(0.07),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: qa.color.withOpacity(0.20), width: 1),
            ),
            child: Row(children: [
              Icon(qa.icon, size: 16, color: qa.color),
              const SizedBox(width: 10),
              Expanded(child: Text(qa.label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: qa.color))),
              Icon(Icons.arrow_forward_ios_rounded, size: 11, color: qa.color.withOpacity(0.5)),
            ]),
          ),
        ),
      ),
    );
  }

  // ── Staff List ─────────────────────────────────────────────────────────────
  Widget _buildStaffList() {
    final staff = [
      _StaffItem('Maria Santos', 'Staff', true),
      _StaffItem('Carlo Reyes', 'Staff', true),
      _StaffItem('Ana Flores', 'Staff', true),
      _StaffItem('Jose Bautista', 'Staff', false),
      _StaffItem('Liza Cruz', 'Staff', true),
    ];
    return _card(
      title: 'Staff Accounts',
      action: 'Manage',
      child: Column(children: staff.map(_buildStaffRow).toList()),
    );
  }

  Widget _buildStaffRow(_StaffItem s) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: s.isActive
                  ? [const Color(0xFF3A7BD5), const Color(0xFF2056A8)]
                  : [Colors.grey.shade300, Colors.grey.shade400],
            ),
          ),
          child: Center(child: Text(s.name[0],
              style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700))),
        ),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
          Text(s.role, style: const TextStyle(fontSize: 11.5, color: _mutedText)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: s.isActive ? _successGreen.withOpacity(0.10) : Colors.grey.withOpacity(0.10),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            s.isActive ? 'Active' : 'Offline',
            style: TextStyle(fontSize: 11, color: s.isActive ? _successGreen : _mutedText, fontWeight: FontWeight.w600),
          ),
        ),
      ]),
    );
  }

  // ── System Status ──────────────────────────────────────────────────────────
  Widget _buildSystemStatus() {
    final items = [
      _StatusItem('Firebase Auth', 'Operational', _successGreen, Icons.verified_rounded),
      _StatusItem('Firestore Database', 'Operational', _successGreen, Icons.storage_rounded),
      _StatusItem('Document Generation', 'Operational', _successGreen, Icons.description_rounded),
      _StatusItem('Backup Service', 'Last backup: Today 3:00 AM', _infoTeal, Icons.backup_rounded),
    ];
    return _card(
      title: 'System Status',
      child: Column(
        children: [
          ...items.map(_buildStatusRow).toList(),
          const SizedBox(height: 10),
          _buildUsageBar('Storage Used', 0.34, _primaryBlue, '3.4 GB / 10 GB'),
          const SizedBox(height: 10),
          _buildUsageBar('Monthly Requests', 0.61, _warningAmber, '6,120 / 10,000'),
        ],
      ),
    );
  }

  Widget _buildStatusRow(_StatusItem s) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(color: s.color.withOpacity(0.10), borderRadius: BorderRadius.circular(8)),
          child: Icon(s.icon, size: 15, color: s.color),
        ),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: _textColor)),
          Text(s.status, style: TextStyle(fontSize: 11.5, color: s.color, fontWeight: FontWeight.w500)),
        ])),
        Container(
          width: 8, height: 8,
          decoration: BoxDecoration(color: s.color, shape: BoxShape.circle),
        ),
      ]),
    );
  }

  Widget _buildUsageBar(String label, double value, Color color, String caption) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500, color: _textColor)),
        Text(caption, style: const TextStyle(fontSize: 11.5, color: _mutedText)),
      ]),
      const SizedBox(height: 6),
      ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: LinearProgressIndicator(
          value: value,
          minHeight: 7,
          backgroundColor: color.withOpacity(0.12),
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    ]);
  }

  // ── Reusable card ──────────────────────────────────────────────────────────
  Widget _card({required String title, String? action, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderColor, width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(title, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: _textColor)),
          if (action != null)
            TextButton(
              onPressed: () {},
              child: Text(action, style: const TextStyle(fontSize: 12.5, color: _primaryBlue)),
            ),
        ]),
        const SizedBox(height: 8),
        child,
      ]),
    );
  }

  // ── Placeholder ────────────────────────────────────────────────────────────
  Widget _buildPlaceholder(String label) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: _primaryBlue.withOpacity(0.08), shape: BoxShape.circle),
          child: Icon(_navItems[_selectedIndex].icon, size: 40, color: _primaryBlue),
        ),
        const SizedBox(height: 16),
        Text(label, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: _textColor)),
        const SizedBox(height: 6),
        Text('$label module coming soon.', style: const TextStyle(fontSize: 14, color: _mutedText)),
      ]),
    );
  }
}

// ── Data models ────────────────────────────────────────────────────────────────
class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}

class _StatData {
  final String label, value, sub, trend;
  final IconData icon;
  final Color color;
  const _StatData(this.label, this.value, this.icon, this.color, this.sub, this.trend);
}

class _ActivityItem {
  final String title, name, time;
  final IconData icon;
  final Color color;
  const _ActivityItem(this.title, this.name, this.time, this.icon, this.color);
}

class _QuickAction {
  final String label;
  final IconData icon;
  final Color color;
  const _QuickAction(this.label, this.icon, this.color);
}

class _StaffItem {
  final String name, role;
  final bool isActive;
  const _StaffItem(this.name, this.role, this.isActive);
}

class _StatusItem {
  final String name, status;
  final Color color;
  final IconData icon;
  const _StatusItem(this.name, this.status, this.color, this.icon);
}