import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class InvestmentOpportunityWidget extends StatelessWidget {
  final Map<String, dynamic> opportunity;
  final VoidCallback? onInvest;
  final VoidCallback? onWatchlist;

  const InvestmentOpportunityWidget({
    super.key,
    required this.opportunity,
    this.onInvest,
    this.onWatchlist,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, colorScheme),
          _buildPerformanceChart(context, colorScheme),
          _buildAnalysisDetails(context, colorScheme),
          _buildActionButtons(context, colorScheme),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ColorScheme colorScheme) {
    final theme = Theme.of(context);
    final riskColor = _getRiskColor(opportunity["riskLevel"] as String);

    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12.w,
                height: 12.w,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    (opportunity["symbol"] as String)
                        .substring(0, 2)
                        .toUpperCase(),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      opportunity["name"] as String,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      opportunity["symbol"] as String,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: riskColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  opportunity["riskLevel"] as String,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: riskColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              _buildMetricCard(
                context,
                colorScheme,
                "Expected Return",
                opportunity["expectedReturn"] as String,
                AppTheme.successLight,
                'trending_up',
              ),
              SizedBox(width: 3.w),
              _buildMetricCard(
                context,
                colorScheme,
                "Time Horizon",
                opportunity["timeHorizon"] as String,
                colorScheme.primary,
                'schedule',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard(
    BuildContext context,
    ColorScheme colorScheme,
    String label,
    String value,
    Color color,
    String iconName,
  ) {
    final theme = Theme.of(context);

    return Expanded(
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomIconWidget(
                  iconName: iconName,
                  color: color,
                  size: 16,
                ),
                SizedBox(width: 1.w),
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 0.5.h),
            Text(
              value,
              style: theme.textTheme.titleSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceChart(BuildContext context, ColorScheme colorScheme) {
    final theme = Theme.of(context);
    final performanceData = opportunity["performanceData"] as List;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Performance Trend",
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            height: 20.h,
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: performanceData.asMap().entries.map((entry) {
                      return FlSpot(
                        entry.key.toDouble(),
                        (entry.value as num).toDouble(),
                      );
                    }).toList(),
                    isCurved: true,
                    color: AppTheme.successLight,
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppTheme.successLight.withValues(alpha: 0.2),
                    ),
                  ),
                ],
                minX: 0,
                maxX: (performanceData.length - 1).toDouble(),
                minY: performanceData
                        .map((e) => e as num)
                        .reduce((a, b) => a < b ? a : b)
                        .toDouble() -
                    5,
                maxY: performanceData
                        .map((e) => e as num)
                        .reduce((a, b) => a > b ? a : b)
                        .toDouble() +
                    5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisDetails(BuildContext context, ColorScheme colorScheme) {
    final theme = Theme.of(context);
    final marketTiming = opportunity["marketTiming"] as Map<String, dynamic>;

    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "AI Analysis",
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  opportunity["analysis"] as String,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'access_time',
                      color: _getTimingColor(marketTiming["signal"] as String),
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      "Market Timing: ${marketTiming["signal"]}",
                      style: theme.textTheme.labelSmall?.copyWith(
                        color:
                            _getTimingColor(marketTiming["signal"] as String),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, ColorScheme colorScheme) {
    return Padding(
      padding: EdgeInsets.all(4.w),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: onWatchlist,
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'bookmark_border',
                    color: colorScheme.primary,
                    size: 18,
                  ),
                  SizedBox(width: 2.w),
                  Text("Watchlist"),
                ],
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: ElevatedButton(
              onPressed: onInvest,
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'trending_up',
                    color: colorScheme.onPrimary,
                    size: 18,
                  ),
                  SizedBox(width: 2.w),
                  Text("Invest Now"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRiskColor(String riskLevel) {
    switch (riskLevel.toLowerCase()) {
      case 'low':
        return AppTheme.successLight;
      case 'medium':
        return AppTheme.warningLight;
      case 'high':
        return AppTheme.errorLight;
      default:
        return AppTheme.warningLight;
    }
  }

  Color _getTimingColor(String signal) {
    switch (signal.toLowerCase()) {
      case 'buy':
        return AppTheme.successLight;
      case 'hold':
        return AppTheme.warningLight;
      case 'sell':
        return AppTheme.errorLight;
      default:
        return AppTheme.warningLight;
    }
  }
}
