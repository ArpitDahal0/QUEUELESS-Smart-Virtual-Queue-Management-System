import 'package:material_ui/material_ui.dart';

import '../utils/app_colors.dart';
import '../widgets/app_widgets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: _buildSelectedTab(context)),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: const Color(0xFF667085),
        selectedLabelStyle: Theme.of(context).textTheme.labelSmall
            ?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: Theme.of(context).textTheme.labelSmall,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_number_outlined),
            activeIcon: Icon(Icons.confirmation_number_rounded),
            label: 'My Queue',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedTab(BuildContext context) {
    switch (_selectedIndex) {
      case 0:
        return _buildHome(context);
      case 1:
        return _buildPlaceholder(
          context,
          icon: Icons.confirmation_number_outlined,
          title: 'My Queue',
          description: 'Queues you join will appear here.',
        );
      case 2:
        return _buildPlaceholder(
          context,
          icon: Icons.history_rounded,
          title: 'History',
          description: 'Your past queue visits will appear here.',
        );
      case 3:
        return _buildPlaceholder(
          context,
          icon: Icons.person_outline_rounded,
          title: 'Profile',
          description: 'Your account details will appear here.',
        );
      default:
        throw StateError('Unexpected dashboard tab: $_selectedIndex');
    }
  }

  Widget _buildHome(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 840),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: AppLogo(iconSize: 24, textSize: 20),
              ),
              const SizedBox(height: 24),
              _buildWelcomeCard(context),
              const SizedBox(height: 30),
              Text('Your Overview', style: textTheme.headlineSmall),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 680
                      ? 3
                      : constraints.maxWidth >= 520
                      ? 2
                      : 1;
                  final cardWidth =
                      (constraints.maxWidth - (columns - 1) * 12) / columns;

                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: _buildStatCard(
                          context,
                          icon: Icons.confirmation_number_outlined,
                          value: '12',
                          label: 'Total Queues Joined',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _buildStatCard(
                          context,
                          icon: Icons.check_circle_outline_rounded,
                          value: '9',
                          label: 'Completed Queues',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _buildStatCard(
                          context,
                          icon: Icons.schedule_rounded,
                          value: '15 min',
                          label: 'Average Waiting Time',
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 30),
              Text('Available Services', style: textTheme.headlineSmall),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 760
                      ? 4
                      : constraints.maxWidth >= 480
                      ? 2
                      : 1;
                  final cardWidth =
                      (constraints.maxWidth - (columns - 1) * 12) / columns;

                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: _buildServiceCard(
                          context,
                          icon: Icons.medical_services_outlined,
                          title: 'Doctor Appointment',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _buildServiceCard(
                          context,
                          icon: Icons.school_outlined,
                          title: 'College Administration',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _buildServiceCard(
                          context,
                          icon: Icons.account_balance_outlined,
                          title: 'Bank Counter',
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: _buildServiceCard(
                          context,
                          icon: Icons.restaurant_outlined,
                          title: 'Cafeteria',
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 30),
              Text('Current Queue', style: textTheme.headlineSmall),
              const SizedBox(height: 12),
              _buildCurrentQueueCard(context),
              const SizedBox(height: 30),
              Text('Recent Activity', style: textTheme.headlineSmall),
              const SizedBox(height: 12),
              _buildRecentActivityCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: _cardDecoration(color: AppColors.navy, borderColor: null),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning, Arpit!',
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.white,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Here’s what’s happening with your queues today.',
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.waving_hand_rounded,
              color: AppColors.white,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String value,
    required String label,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: const BoxConstraints(minHeight: 164),
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primaryBlue, size: 23),
          ),
          const SizedBox(height: 16),
          Text(value, style: textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(label, style: textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context, {
    required IconData icon,
    required String title,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 88),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primaryBlue, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleSmall),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentQueueCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(color: AppColors.navy, borderColor: null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.school_outlined,
                  color: AppColors.white,
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'College Administration',
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'Queue Number',
            style: textTheme.labelSmall?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 4),
          Text(
            'A017',
            style: textTheme.headlineMedium?.copyWith(
              color: AppColors.white,
              fontSize: 34,
            ),
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildQueueDetail(
                  context,
                  label: 'People Ahead',
                  value: '4',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildQueueDetail(
                  context,
                  label: 'Estimated Waiting Time',
                  value: '12 minutes',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQueueDetail(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(color: Colors.white70),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.titleSmall?.copyWith(
            color: AppColors.white,
            fontSize: 17,
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivityCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildActivityItem(
            context,
            icon: Icons.medical_services_outlined,
            title: 'Doctor Appointment',
            detail: 'Queue D021 · Today, 9:15 AM',
          ),
          const Divider(height: 1, color: AppColors.lightBlue),
          _buildActivityItem(
            context,
            icon: Icons.account_balance_outlined,
            title: 'Bank Counter',
            detail: 'Queue B008 · Yesterday, 2:40 PM',
          ),
          const Divider(height: 1, color: AppColors.lightBlue),
          _buildActivityItem(
            context,
            icon: Icons.restaurant_outlined,
            title: 'Cafeteria',
            detail: 'Queue C004 · Dec 26, 12:05 PM',
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String detail,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primaryBlue, size: 23),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(detail, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.primaryBlue,
            size: 20,
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration({
    Color color = AppColors.white,
    Color? borderColor = const Color(0xFFE5EAF2),
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18),
      border: borderColor == null ? null : Border.all(color: borderColor),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0D0B2A5B),
          blurRadius: 18,
          offset: Offset(0, 6),
        ),
      ],
    );
  }

  Widget _buildPlaceholder(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(icon, color: AppColors.primaryBlue, size: 36),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
