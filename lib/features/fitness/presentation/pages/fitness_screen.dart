import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/fitness_provider.dart';
import '../../../../core/constants/app_colors.dart';

class FitnessScreen extends StatefulWidget {
  const FitnessScreen({super.key});

  @override
  State<FitnessScreen> createState() => _FitnessScreenState();
}

class _FitnessScreenState extends State<FitnessScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ['Cardio', 'Strength', 'Yoga'];

  @override
  Widget build(BuildContext context) {
    final fitnessProvider = context.watch<FitnessProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fitness'),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
        ],
      ),
      body: fitnessProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => fitnessProvider.fetchStats(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Activity Overview', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    if (fitnessProvider.stats != null) _buildActivityChart(fitnessProvider.stats!.weeklySteps),
                    const SizedBox(height: 32),
                    Text('Workouts', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 16),
                    _buildFilters(),
                    const SizedBox(height: 16),
                    _buildWorkoutList(),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildActivityChart(List<int> weeklySteps) {
    return Container(
      height: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient.scale(0.8),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const style = TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold);
                  switch (value.toInt()) {
                    case 0: return const Text('M', style: style);
                    case 1: return const Text('T', style: style);
                    case 2: return const Text('W', style: style);
                    case 3: return const Text('T', style: style);
                    case 4: return const Text('F', style: style);
                    case 5: return const Text('S', style: style);
                    case 6: return const Text('S', style: style);
                    default: return const Text('', style: style);
                  }
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: weeklySteps.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.toDouble())).toList(),
              isCurved: true,
              color: Colors.white,
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.white.withOpacity(0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedFilterIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ChoiceChip(
              label: Text(_filters[index]),
              selected: isSelected,
              onSelected: (selected) {
                setState(() => _selectedFilterIndex = index);
              },
              backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
              selectedColor: Theme.of(context).colorScheme.primary,
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWorkoutList() {
    // Dummy data based on selected filter
    final workouts = [
      {'title': 'HIIT Cardio Blast', 'duration': '30 min', 'difficulty': 'Hard', 'icon': Icons.local_fire_department, 'color': Colors.orange},
      {'title': 'Full Body Strength', 'duration': '45 min', 'difficulty': 'Medium', 'icon': Icons.fitness_center, 'color': Colors.blue},
      {'title': 'Morning Vinyasa', 'duration': '20 min', 'difficulty': 'Easy', 'icon': Icons.self_improvement, 'color': Colors.green},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: workouts.length,
      itemBuilder: (context, index) {
        final workout = workouts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (workout['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(workout['icon'] as IconData, color: workout['color'] as Color),
            ),
            title: Text(workout['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                children: [
                  Icon(Icons.timer_outlined, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text(workout['duration'] as String, style: TextStyle(color: Colors.grey.shade600)),
                  const SizedBox(width: 16),
                  Icon(Icons.speed, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text(workout['difficulty'] as String, style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.play_circle_fill, size: 36, color: AppColors.primary),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Start ${workout['title']}?'),
                    content: const Text('Are you ready to begin this workout session?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Starting ${workout['title']}!')));
                        },
                        child: const Text('Start Workout'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
