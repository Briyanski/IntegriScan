import 'package:flutter/material.dart';

class ScanRecord {
  final DateTime date;
  final String condition;
  final double severity; // 0.0 - 1.0
  const ScanRecord({required this.date, required this.condition, required this.severity});
}

final _history = <ScanRecord>[
  ScanRecord(date: DateTime.now().subtract(const Duration(days: 1)), condition: 'Eczema patch (forearm)', severity: 0.4),
  ScanRecord(date: DateTime.now().subtract(const Duration(days: 4)), condition: 'Eczema patch (forearm)', severity: 0.55),
  ScanRecord(date: DateTime.now().subtract(const Duration(days: 9)), condition: 'Eczema patch (forearm)', severity: 0.7),
  ScanRecord(date: DateTime.now().subtract(const Duration(days: 16)), condition: 'Mild acne (cheek)', severity: 0.3),
];

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        children: [
          Text('Progress', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text('Track how a condition changes over time', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Severity trend', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    Row(children: [
                      Icon(Icons.trending_down_rounded, color: Colors.green, size: 18),
                      const SizedBox(width: 4),
                      const Text('Improving', style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.w600)),
                    ]),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 120,
                  child: _TrendChart(records: _history.reversed.toList(), color: scheme.primary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const Text('History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          ..._history.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _HistoryTile(record: r),
              )),
        ],
      ),
    );
  }
}

class _TrendChart extends StatelessWidget {
  final List<ScanRecord> records;
  final Color color;
  const _TrendChart({required this.records, required this.color});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.infinite,
      painter: _LinePainter(values: records.map((r) => r.severity).toList(), color: color),
    );
  }
}

class _LinePainter extends CustomPainter {
  final List<double> values;
  final Color color;
  _LinePainter({required this.values, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()..color = color;
    final path = Path();
    final stepX = values.length > 1 ? size.width / (values.length - 1) : 0.0;

    for (var i = 0; i < values.length; i++) {
      final x = stepX * i;
      final y = size.height - (values[i] * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);

    for (var i = 0; i < values.length; i++) {
      final x = stepX * i;
      final y = size.height - (values[i] * size.height);
      canvas.drawCircle(Offset(x, y), 4, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _LinePainter oldDelegate) => oldDelegate.values != values;
}

class _HistoryTile extends StatelessWidget {
  final ScanRecord record;
  const _HistoryTile({required this.record});

  @override
  Widget build(BuildContext context) {
    final pct = (record.severity * 100).round();
    final color = record.severity > 0.6 ? Colors.redAccent : (record.severity > 0.35 ? Colors.orange : Colors.green);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
            child: Text('$pct%', style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(record.condition, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                const SizedBox(height: 2),
                Text(_formatDate(record.date), style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ],
      ),
    );
  }

  String _formatDate(DateTime d) {
    final days = DateTime.now().difference(d).inDays;
    if (days == 0) return 'Today';
    if (days == 1) return 'Yesterday';
    return '$days days ago';
  }
}