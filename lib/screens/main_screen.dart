import 'package:flutter/material.dart';
import '../theme.dart';
import 'dashboard_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _activeIndex = 0;

  final _tabs = const [
    _NavTab(icon: Icons.grid_view_rounded, label: 'Dashboard'),
    _NavTab(icon: Icons.trending_up_rounded, label: 'Progress'),
    _NavTab(icon: Icons.map_rounded, label: 'Roadmap'),
    _NavTab(icon: Icons.settings_rounded, label: 'Settings'),
    _NavTab(icon: Icons.person_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _activeIndex,
        children: [
          const DashboardScreen(),
          _PlaceholderScreen(label: _tabs[1].label),
          _PlaceholderScreen(label: _tabs[2].label),
          _PlaceholderScreen(label: _tabs[3].label),
          _PlaceholderScreen(label: _tabs[4].label),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        activeIndex: _activeIndex,
        tabs: _tabs,
        onTap: (i) => setState(() => _activeIndex = i),
      ),
    );
  }
}

class _NavTab {
  final IconData icon;
  final String label;
  const _NavTab({required this.icon, required this.label});
}

class _BottomNav extends StatelessWidget {
  final int activeIndex;
  final List<_NavTab> tabs;
  final ValueChanged<int> onTap;

  const _BottomNav({
    required this.activeIndex,
    required this.tabs,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF161617),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(tabs.length, (i) {
              final isActive = i == activeIndex;
              return GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        tabs[i].icon,
                        size: 20,
                        color: isActive ? AppColors.green : AppColors.textMuted,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        tabs[i].label,
                        style: TextStyle(
                          fontSize: 10,
                          color: isActive ? AppColors.green : AppColors.textMuted,
                          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _PlaceholderScreen extends StatelessWidget {
  final String label;
  const _PlaceholderScreen({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: const TextStyle(color: AppColors.textSecondary, fontSize: 18),
      ),
    );
  }
}
