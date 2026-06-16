import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/aktivitas_provider.dart';
import '../utils/app_theme.dart';
import 'package:intl/intl.dart';

class GrafikScreen extends StatefulWidget {
  const GrafikScreen({Key? key}) : super(key: key);

  @override
  State<GrafikScreen> createState() => _GrafikScreenState();
}

class _GrafikScreenState extends State<GrafikScreen> {
  int _selectedTab = 0; // 0: Langkah, 1: Kalori

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      body: SafeArea(
        child: Consumer<AktivitasProvider>(
          builder: (context, provider, _) {
            final riwayat = provider.riwayatAktivitas.take(7).toList().reversed.toList();

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Grafik Aktivitas',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '7 Hari Terakhir',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Tab switcher
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppTheme.cardDark,
                      borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                    ),
                    child: Row(
                      children: [
                        _buildTab('Langkah', 0),
                        _buildTab('Kalori', 1),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Chart Card
                  Container(
                    height: 350,
                    padding: const EdgeInsets.fromLTRB(16, 32, 24, 24),
                    decoration: BoxDecoration(
                      color: AppTheme.cardDark,
                      borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                      boxShadow: AppTheme.shadowSm,
                    ),
                    child: riwayat.isEmpty
                        ? const Center(
                            child: Text(
                              'Belum ada data yang cukup',
                              style: TextStyle(color: AppTheme.textSecondary),
                            ),
                          )
                        : _selectedTab == 0
                            ? _buildStepsChart(riwayat)
                            : _buildCaloriesChart(riwayat),
                  ),
                  const SizedBox(height: 32),

                  // Summary
                  if (riwayat.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                            ),
                            child: const Icon(Icons.analytics_rounded, color: Colors.white),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rata-rata ${_selectedTab == 0 ? 'Langkah' : 'Kalori'}/hari',
                                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _calculateAverage(riwayat, _selectedTab),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : AppTheme.textSecondary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepsChart(List riwayat) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: _getMaxY(riwayat, 0),
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipColor: (group) => AppTheme.primaryDark,
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                '${rod.toY.round()} langkah\n',
                const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: DateFormat('dd MMM').format(riwayat[group.x.toInt()].tanggal),
                    style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12, fontWeight: FontWeight.normal),
                  ),
                ],
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= riwayat.length) return const SizedBox.shrink();
                final date = riwayat[value.toInt()].tanggal;
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    DateFormat('EE').format(date),
                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 2000,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.white.withOpacity(0.05),
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(riwayat.length, (i) {
          final isToday = riwayat[i].tanggal.day == DateTime.now().day;
          return BarChartGroupData(
            x: i,
            barRods: [
              BarChartRodData(
                toY: riwayat[i].langkah.toDouble(),
                color: isToday ? AppTheme.primary : AppTheme.primary.withOpacity(0.4),
                width: 22,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildCaloriesChart(List riwayat) {
    List<FlSpot> spots = [];
    for (int i = 0; i < riwayat.length; i++) {
      spots.add(FlSpot(i.toDouble(), riwayat[i].kalori));
    }

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.white.withOpacity(0.05),
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() >= riwayat.length) return const SizedBox.shrink();
                final date = riwayat[value.toInt()].tanggal;
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    DateFormat('EE').format(date),
                    style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                  ),
                );
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: const Color(0xFFF59E0B),
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: const Color(0xFFF59E0B).withOpacity(0.15),
            ),
          ),
        ],
      ),
    );
  }

  double _getMaxY(List riwayat, int type) {
    if (riwayat.isEmpty) return 10000;
    double max = 0;
    for (var item in riwayat) {
      final val = type == 0 ? item.langkah.toDouble() : item.kalori;
      if (val > max) max = val;
    }
    // Add 20% padding to top
    return max == 0 ? (type == 0 ? 10000 : 500) : max * 1.2;
  }

  String _calculateAverage(List riwayat, int type) {
    if (riwayat.isEmpty) return '0';
    double sum = 0;
    for (var item in riwayat) {
      sum += type == 0 ? item.langkah : item.kalori;
    }
    final avg = sum / riwayat.length;
    if (type == 0) {
      return avg.toStringAsFixed(0);
    } else {
      return avg.toStringAsFixed(1);
    }
  }
}
