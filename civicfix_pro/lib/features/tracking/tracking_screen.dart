import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reports', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16.0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: _buildReportCard(index).animate().fadeIn(delay: (100 * index).ms).slideY(begin: 0.1),
                  );
                },
                childCount: 3,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildReportCard(int index) {
    final status = index == 0 ? 'Pending' : (index == 1 ? 'Assigned' : 'Resolved');
    final color = status == 'Pending' ? AppTheme.saffronCore : (status == 'Assigned' ? Colors.blue : AppTheme.greenCore);

    return GlassContainer(
      padding: const EdgeInsets.all(16),
      borderRadius: BorderRadius.circular(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Report #${1042 - index}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color),
                ),
                child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Mock before/after carousel text
          SizedBox(
            height: 120,
            child: PageView(
              children: [
                _buildImageMock('Before', 'https://images.unsplash.com/photo-1515162816999-a0c47dc192f7?fit=crop&w=400&h=200'),
                if (status == 'Resolved')
                  _buildImageMock('After', 'https://images.unsplash.com/photo-1449034446853-66c86144b0ad?fit=crop&w=400&h=200'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Neumorphic Timeline Stepper Mock
          Row(
            children: [
              _buildTimelineNode(true),
              _buildTimelineLine(status == 'Assigned' || status == 'Resolved'),
              _buildTimelineNode(status == 'Assigned' || status == 'Resolved'),
              _buildTimelineLine(status == 'Resolved'),
              _buildTimelineNode(status == 'Resolved'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildImageMock(String label, String url) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(image: NetworkImage(url), fit: BoxFit.cover),
      ),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: const BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.only(topRight: Radius.circular(12), bottomLeft: Radius.circular(12)),
          ),
          child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
      ),
    );
  }

  Widget _buildTimelineNode(bool isActive) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? AppTheme.greenCore : Colors.grey.shade400,
        boxShadow: isActive ? [BoxShadow(color: AppTheme.greenCore.withOpacity(0.5), blurRadius: 6, spreadRadius: 2)] : [],
      ),
    );
  }

  Widget _buildTimelineLine(bool isActive) {
    return Expanded(
      child: Container(
        height: 4,
        color: isActive ? AppTheme.greenCore : Colors.grey.shade400,
      ),
    );
  }
}
