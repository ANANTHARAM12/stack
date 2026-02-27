import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/analysis_model.dart';

class PremiumAnalysisView extends StatelessWidget {
  final AnalysisResult result;
  const PremiumAnalysisView({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMainCard(),
        const SizedBox(height: 30),
        _buildStrategicRecommendations(),
        const SizedBox(height: 30),
        _buildNoiseFiltering(),
        const SizedBox(height: 30),
        _buildTopicIntelligence(),
      ],
    );
  }

  Widget _buildMainCard() {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: const Color(0xFF0F121E),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF1E2235)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result.videoTitle.toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${result.viewCount} global views',
                      style: const TextStyle(color: Color(0xFF4A4E69), fontSize: 12),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  _actionBtn(Icons.picture_as_pdf_outlined, 'PDF'),
                  const SizedBox(width: 10),
                  _actionBtn(Icons.table_chart_outlined, 'Excel'),
                ],
              )
            ],
          ),
          const SizedBox(height: 40),
          Center(
            child: SizedBox(
              height: 250,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      sectionsSpace: 0,
                      centerSpaceRadius: 80,
                      sections: [
                        PieChartSectionData(color: Colors.blueAccent, value: result.stats.neutral.toDouble() + 1, radius: 25, showTitle: false),
                        PieChartSectionData(color: Colors.greenAccent, value: result.stats.positive.toDouble(), radius: 25, showTitle: false),
                        PieChartSectionData(color: Colors.redAccent, value: (result.stats.bad + result.stats.sad).toDouble() + 0.1, radius: 25, showTitle: false),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        result.stats.avgScore.toStringAsFixed(2),
                        style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                      ),
                      const Text(
                        'SENTIMENT SCORE',
                        style: TextStyle(color: Colors.orangeAccent, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _infoBlock('Deep Intelligence Summary', result.summary),
              ),
              const SizedBox(width: 40),
              Expanded(
                child: _infoBlock('Impact Analysis', result.impactAnalysis.isNotEmpty ? result.impactAnalysis.join('\n\n') : 'No impact data available for this video yet.'),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF070912),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E2235)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _infoBlock(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(radius: 3, backgroundColor: Colors.blueAccent),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 15),
        Text(
          content,
          style: const TextStyle(color: Color(0xFF8A8F9E), fontSize: 13, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildStrategicRecommendations() {
    return Container(
       padding: const EdgeInsets.all(25),
       decoration: BoxDecoration(
         color: const Color(0xFF0F121E),
         borderRadius: BorderRadius.circular(24),
         border: Border.all(color: const Color(0xFF1E2235)),
       ),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
            const Row(
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: Colors.blueAccent, size: 24),
                SizedBox(width: 12),
                Text('Strategic Recommendations Engine', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 25),
            if (result.suggestions.isEmpty)
              const Center(child: Text('No recommendations available for this video', style: TextStyle(color: Colors.grey, fontSize: 14))),
            ...result.suggestions.map((suggestion) => Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF070912),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.greenAccent.withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.edit, color: Colors.greenAccent, size: 14),
                        const SizedBox(width: 8),
                        Text('AI INSIGHT', style: TextStyle(color: Colors.greenAccent.withValues(alpha: 0.7), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      suggestion,
                      style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.5),
                    ),
                  ],
                ),
              ),
            )).toList()
         ],
       ),
    );
  }

  Widget _buildNoiseFiltering() {
    return Container(
       padding: const EdgeInsets.all(25),
       decoration: BoxDecoration(
         color: const Color(0xFF0F121E),
         borderRadius: BorderRadius.circular(24),
         border: Border.all(color: const Color(0xFF1E2235)),
       ),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
            const Row(
              children: [
                Icon(Icons.security_rounded, color: Color(0xFF4A4E69), size: 24),
                SizedBox(width: 12),
                Text('Noise Filtering Engine', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            if (result.spamSamples.isEmpty)
               const Text('• No significant noise detected.', style: TextStyle(color: Colors.white54, fontSize: 14)),
            ...result.spamSamples.map((spam) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('• ${spam.length > 100 ? spam.substring(0, 100) + '...' : spam}', style: const TextStyle(color: Colors.white54, fontSize: 14)),
            )).toList(),
         ],
       ),
    );
  }

  Widget _buildTopicIntelligence() {
     final topics = result.stats.topicTrends;
     return Row(
       children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(25),
              height: 250,
              decoration: BoxDecoration(
                color: const Color(0xFF0F121E),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF1E2235)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Topic Intelligence Matrix', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  if (topics.isEmpty)
                    const Center(child: Text('No common topics identified', style: TextStyle(color: Colors.grey, fontSize: 12))),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: topics.entries.map((e) => _topicChip('${e.key} (${e.value})')).toList(),
                  )
                ],
              ),
            ),
          ),
          const SizedBox(width: 30),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(25),
              height: 250,
              decoration: BoxDecoration(
                color: const Color(0xFF0F121E),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF1E2235)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const Text('Thumbnail & Title Impact', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                   const SizedBox(height: 20),
                   if (result.impactAnalysis.isEmpty)
                      const Expanded(child: Center(child: Text('No correlation data available.', style: TextStyle(color: Color(0xFF4A4E69))))),
                   ...result.impactAnalysis.map((impact) => Padding(
                     padding: const EdgeInsets.only(bottom: 10),
                     child: Text('• $impact', style: const TextStyle(color: Color(0xFF8A8F9E), fontSize: 12, height: 1.4)),
                   )).toList(),
                ],
              ),
            ),
          )
       ],
     );
  }

  Widget _topicChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF070912),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('#', style: TextStyle(color: Color(0xFF4A4E69), fontWeight: FontWeight.bold)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(color: Color(0xFF8A8F9E), fontSize: 12)),
        ],
      ),
    );
  }
}
