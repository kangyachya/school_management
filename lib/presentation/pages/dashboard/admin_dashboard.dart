// lib/presentation/pages/dashboard/admin_dashboard.dart
import 'package:flutter/material.dart';
import 'package:school_management/data/models/user_profile.dart';
import 'package:school_management/data/repositories/auth_repository.dart';
import 'package:school_management/presentation/pages/login_page.dart';
import 'widgets/dashboard_card.dart';
import 'widgets/stats_grid.dart';
import 'widgets/recent_activity.dart';

class AdminDashboard extends StatefulWidget {
  final UserProfile user;
  
  const AdminDashboard({super.key, required this.user});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;

  // Mock data - nanti diganti dengan data real dari Supabase
  final Map<String, int> _statsData = {
    'Total Students': 1247,
    'Total Teachers': 48,
    'Total Classes': 36,
    'Today Attendance': 89,
  };

  final List<Map<String, dynamic>> _recentActivities = [
    {
      'title': 'New student registered',
      'description': 'John Doe joined Class 10A',
      'time': '10 min ago',
      'icon': Icons.person_add,
      'color': Colors.green,
    },
    {
      'title': 'Attendance report generated',
      'description': 'Monthly attendance report for November',
      'time': '1 hour ago',
      'icon': Icons.assignment,
      'color': Colors.blue,
    },
    {
      'title': 'New announcement posted',
      'description': 'School holiday announcement',
      'time': '2 hours ago',
      'icon': Icons.announcement,
      'color': Colors.orange,
    },
    {
      'title': 'Fee payment received',
      'description': 'Payment from Jane Smith for December',
      'time': '3 hours ago',
      'icon': Icons.payment,
      'color': Colors.purple,
    },
  ];

  Future<void> _showLogoutConfirmation() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 8),
              Text('Logout Confirmation'),
            ],
          ),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (result == true) {
      await _performLogout();
    }
  }

Future<void> _performLogout() async {
  try {
    final authRepository = AuthRepository();
    await authRepository.signOut();
    
    // Navigate back to login page
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (route) => false,
      );
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildDesktopLayout() {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar Navigation
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onItemTapped,
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people),
                label: Text('Students'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.school),
                label: Text('Teachers'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.class_),
                label: Text('Classes'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.assignment),
                label: Text('Reports'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          // Main Content
          Expanded(
            child: _buildMainContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      body: _buildMainContent(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Students',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Teachers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.class_),
            label: 'Classes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment),
            label: 'Reports',
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return CustomScrollView(
      slivers: [
        // App Bar
        SliverAppBar(
          title: Text(
            'Admin Dashboard',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {},
            ),
            _buildAccountPopup(),
          ],
          floating: true,
          snap: true,
        ),
        
        // Welcome Section
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back, ${widget.user.fullName}!',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Here\'s what\'s happening today',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        ),
        
        // Stats Grid
        SliverToBoxAdapter(
          child: StatsGrid(statsData: _statsData),
        ),
        
        // Quick Actions
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    DashboardCard(
                      title: 'Manage Students',
                      icon: Icons.people,
                      color: Colors.blue,
                      onTap: () => _showComingSoon('Manage Students'),
                    ),
                    DashboardCard(
                      title: 'Manage Teachers',
                      icon: Icons.school,
                      color: Colors.green,
                      onTap: () => _showComingSoon('Manage Teachers'),
                    ),
                    DashboardCard(
                      title: 'Class Setup',
                      icon: Icons.class_,
                      color: Colors.orange,
                      onTap: () => _showComingSoon('Class Setup'),
                    ),
                    DashboardCard(
                      title: 'Generate Reports',
                      icon: Icons.assessment,
                      color: Colors.purple,
                      onTap: () => _showComingSoon('Generate Reports'),
                    ),
                    DashboardCard(
                      title: 'Attendance',
                      icon: Icons.fact_check,
                      color: Colors.red,
                      onTap: () => _showComingSoon('Attendance'),
                    ),
                    DashboardCard(
                      title: 'Announcements',
                      icon: Icons.announcement,
                      color: Colors.teal,
                      onTap: () => _showComingSoon('Announcements'),
                    ),
                    DashboardCard(
                      title: 'Finance',
                      icon: Icons.attach_money,
                      color: Colors.indigo,
                      onTap: () => _showComingSoon('Finance'),
                    ),
                    DashboardCard(
                      title: 'Settings',
                      icon: Icons.settings,
                      color: Colors.grey,
                      onTap: () => _showComingSoon('Settings'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        
        // Recent Activity
        SliverToBoxAdapter(
          child: RecentActivity(activities: _recentActivities),
        ),
        
        const SliverToBoxAdapter(
          child: SizedBox(height: 20),
        ),
      ],
    );
  }

  Widget _buildAccountPopup() {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.account_circle),
      onSelected: (value) {
        _handleAccountMenuSelection(value);
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<String>(
          value: 'profile',
          child: Row(
            children: [
              const Icon(Icons.person, size: 20),
              const SizedBox(width: 8),
              Text('Profile', style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'settings',
          child: Row(
            children: [
              const Icon(Icons.settings, size: 20),
              const SizedBox(width: 8),
              Text('Settings', style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              const Icon(Icons.logout, size: 20, color: Colors.red),
              const SizedBox(width: 8),
              Text('Logout', 
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _handleAccountMenuSelection(String value) async {
    switch (value) {
      case 'profile':
        _showComingSoon('Profile Settings');
        break;
      
      case 'settings':
        _showComingSoon('App Settings');
        break;
      
      case 'logout':
        await _showLogoutConfirmation();
        break;
    }
  }

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming Soon!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 720;
    
    return isDesktop ? _buildDesktopLayout() : _buildMobileLayout();
  }
}