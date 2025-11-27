// lib/presentation/pages/dashboard_page.dart
import 'package:flutter/material.dart';
import 'package:school_management/data/repositories/auth_repository.dart';
import 'package:school_management/data/models/user_profile.dart';
import 'dashboard/admin_dashboard.dart';
import 'dashboard/teacher_dashboard.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final AuthRepository _authRepository = AuthRepository();
  UserProfile? _currentUser;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final user = await _authRepository.getCurrentUserProfile();
      setState(() {
        _currentUser = user;
        _isLoading = false;
      });
    } catch (e) {
      // Handle error
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildDashboardByRole() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_currentUser == null) {
      return _buildErrorState();
    }

    switch (_currentUser!.role) {
      case 'admin':
        return AdminDashboard(user: _currentUser!);
      case 'teacher':
        return TeacherDashboard(user: _currentUser!);
      case 'student':
        return _buildPlaceholder('Student Dashboard');
      case 'parent':
        return _buildPlaceholder('Parent Dashboard');
      default:
        return _buildErrorState();
    }
  }

  Widget _buildPlaceholder(String title) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('$title - Coming Soon'),
      ),
    );
  }

  Widget _buildErrorState() {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Error Loading Dashboard',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Please try again later',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loadUserData,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildDashboardByRole();
  }
}