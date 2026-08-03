import 'package:flutter/material.dart';
import '../models/disease.dart';
import 'discovery_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Good morning 👋', style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text('Let\'s check your skin', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              const CircleAvatar(
                radius: 22,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Quick stat strip
          Row(
            children: [
              Expanded(child: _StatCard(label: 'Scans done', value: '12', icon: Icons.camera_alt_rounded, color: scheme.primary)),
              const SizedBox(width: 12),
              Expanded(child: _StatCard(label: 'This week', value: '3', icon: Icons.calendar_today_rounded, color: Colors.orange)),
              const SizedBox(width: 12),
              Expanded(child: _StatCard(label: 'Alerts', value: '1', icon: Icons.warning_amber_rounded, color: Colors.redAccent)),
            ],
          ),

          const SizedBox(height: 24),
          const Text('Learn about conditions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          const Text('Understand causes and effects', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 12),

          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: sampleDiseases.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final d = sampleDiseases[i];
                return _DiseaseMiniCard(
                  emoji: d.iconAsset,
                  name: d.name,
                  category: d.category,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DiseaseDetailScreen(disease: d))),
                );
              },
            ),
          ),

          const SizedBox(height: 24),
          const Text('Reminder', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                Icon(Icons.notifications_active_rounded, color: scheme.primary),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Tap the scan button below to check a spot on your skin.', style: TextStyle(fontSize: 13)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 2),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }
}

class _DiseaseMiniCard extends StatelessWidget {
  final String emoji;
  final String name;
  final String category;
  final VoidCallback onTap;

  const _DiseaseMiniCard({required this.emoji, required this.name, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 130,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 26)),
            const Spacer(),
            Text(name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            const SizedBox(height: 4),
            Text(category, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}