// lib/presentation/pages/dashboard/teacher_dashboard.dart
import 'package:flutter/material.dart';
import 'package:school_management/data/models/user_profile.dart';
import 'package:school_management/data/repositories/auth_repository.dart';
import 'package:school_management/presentation/pages/login_page.dart';
import 'widgets/dashboard_card.dart';
import 'widgets/stats_grid.dart';
import 'widgets/recent_activity.dart';

class TeacherDashboard extends StatefulWidget {
  final UserProfile user;
  
  const TeacherDashboard({super.key, required this.user});

  @override
  State<TeacherDashboard> createState() => _TeacherDashboardState();
}

class _TeacherDashboardState extends State<TeacherDashboard> {
  int _selectedIndex = 0;

  // Mock data untuk teacher
  final Map<String, dynamic> _teacherStats = {
    'Total Students': 156,
    'Classes Today': 3,
    'Pending Grading': 24,
    'Attendance Rate': 92,
  };

  final List<Map<String, dynamic>> _todaySchedule = [
    {
      'subject': 'Mathematics',
      'class': '10A',
      'time': '08:00 - 09:30',
      'room': 'Room 101',
    },
    {
      'subject': 'Physics',
      'class': '11B',
      'time': '10:00 - 11:30',
      'room': 'Lab 201',
    },
    {
      'subject': 'Mathematics',
      'class': '10C',
      'time': '13:00 - 14:30',
      'room': 'Room 102',
    },
  ];

  final List<Map<String, dynamic>> _recentActivities = [
    {
      'title': 'Assignment submitted',
      'description': 'Algebra homework from Class 10A',
      'time': '15 min ago',
      'icon': Icons.assignment_turned_in,
      'color': Colors.green,
    },
    {
      'title': 'Attendance marked',
      'description': 'Physics class - 11B',
      'time': '2 hours ago',
      'icon': Icons.check_circle,
      'color': Colors.blue,
    },
    {
      'title': 'New message',
      'description': 'From student: Jane Smith',
      'time': '3 hours ago',
      'icon': Icons.message,
      'color': Colors.orange,
    },
    {
      'title': 'Grade updated',
      'description': 'Mid-term exam results',
      'time': '5 hours ago',
      'icon': Icons.grade,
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
                icon: Icon(Icons.assignment),
                label: Text('Assignments'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.grade),
                label: Text('Grading'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.fact_check),
                label: Text('Attendance'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.schedule),
                label: Text('Schedule'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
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
            icon: Icon(Icons.assignment),
            label: 'Assignments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grade),
            label: 'Grading',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fact_check),
            label: 'Attendance',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule),
            label: 'Schedule',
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
            'Teacher Dashboard',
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
                  'Good morning, ${widget.user.fullName}!',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Ready for today\'s classes?',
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
          child: StatsGrid(statsData: _teacherStats),
        ),
        
        // Today's Schedule
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Today\'s Schedule',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    TextButton(
                      onPressed: () => _showComingSoon('Full Schedule'),
                      child: const Text('View All'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: _todaySchedule.map((schedule) {
                        return ListTile(
                          leading: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                          ),
                          title: Text(
                            '${schedule['subject']} - ${schedule['class']}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text('${schedule['time']} • ${schedule['room']}'),
                          trailing: FilledButton(
                            onPressed: () => _showComingSoon('Take Attendance'),
                            child: const Text('Attendance'),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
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
                  crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    DashboardCard(
                      title: 'Take Attendance',
                      icon: Icons.fact_check,
                      color: Colors.green,
                      onTap: () => _showComingSoon('Take Attendance'),
                    ),
                    DashboardCard(
                      title: 'Grade Assignments',
                      icon: Icons.grade,
                      color: Colors.orange,
                      onTap: () => _showComingSoon('Grade Assignments'),
                    ),
                    DashboardCard(
                      title: 'Create Assignment',
                      icon: Icons.assignment,
                      color: Colors.blue,
                      onTap: () => _showComingSoon('Create Assignment'),
                    ),
                    DashboardCard(
                      title: 'Class Materials',
                      icon: Icons.library_books,
                      color: Colors.purple,
                      onTap: () => _showComingSoon('Class Materials'),
                    ),
                    DashboardCard(
                      title: 'Student Progress',
                      icon: Icons.trending_up,
                      color: Colors.teal,
                      onTap: () => _showComingSoon('Student Progress'),
                    ),
                    DashboardCard(
                      title: 'Messages',
                      icon: Icons.message,
                      color: Colors.red,
                      onTap: () => _showComingSoon('Messages'),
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