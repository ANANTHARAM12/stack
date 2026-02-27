import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/analysis_provider.dart';
import '../widgets/premium_widgets.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _urlController = TextEditingController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<AnalysisProvider>().fetchHistory());
  }

  @override
  Widget build(BuildContext context) {
    final analysis = Provider.of<AnalysisProvider>(context);
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF070912), // matching AuthScreen
      body: Row(
        children: [
          _buildSidebar(auth),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopHeader(),
                  const SizedBox(height: 30),
                  _buildUrlSearch(analysis),
                  const SizedBox(height: 40),
                  _buildStatsGrid(analysis),
                  const SizedBox(height: 40),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _buildMainAnalysisArea(analysis)),
                      const SizedBox(width: 30),
                      Expanded(flex: 1, child: _buildRightPanel(analysis)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(AuthProvider auth) {
    return Container(
      width: 260,
      color: const Color(0xFF0F121E),
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: [
          _buildBrand(),
          const SizedBox(height: 50),
          _sidebarItem(0, Icons.grid_view_rounded, 'Overview'),
          _sidebarItem(1, Icons.history_rounded, 'Analysis History'),
          _sidebarItem(2, Icons.trending_up_rounded, 'Trend Reports'),
          _sidebarItem(3, Icons.settings_outlined, 'Settings'),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            title: const Text('Sign Out', style: TextStyle(color: Colors.redAccent)),
            onTap: () => auth.logout(),
          ),
        ],
      ),
    );
  }

  Widget _buildBrand() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(4),
            child: const Icon(Icons.pie_chart, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),
          const Text(
            'SentimentAI',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarItem(int index, IconData icon, String title) {
    bool selected = _selectedIndex == index;
    return ListTile(
      selected: selected,
      onTap: () => setState(() => _selectedIndex = index),
      leading: Icon(icon, color: selected ? const Color(0xFF5369FF) : const Color(0xFF4A4E69)),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.white : const Color(0xFF4A4E69),
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      selectedTileColor: const Color(0xFF5369FF).withOpacity(0.1),
    );
  }

  Widget _buildTopHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Intelligence Dashboard',
              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Analyze audience sentiment and emotional drivers',
              style: TextStyle(color: Colors.grey[500], fontSize: 14),
            ),
          ],
        ),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('User #2', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text('Enterprise Plan', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
            const SizedBox(width: 15),
            const CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xFF1E2235),
              child: Icon(Icons.person, color: Colors.blueAccent),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUrlSearch(AnalysisProvider analysis) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1E2235),
        borderRadius: BorderRadius.circular(30),
      ),
      child: TextField(
        controller: _urlController,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: 'https://youtube.com/watch?v=...',
          hintStyle: const TextStyle(color: Color(0xFF4A4E69)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          border: InputBorder.none,
          suffixIcon: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 30),
              ),
              onPressed: analysis.isLoading ? null : () => _handleAnalysis(analysis),
              child: analysis.isLoading 
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) 
                : const Text('Analyze Now', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleAnalysis(AnalysisProvider analysis) async {
    if (_urlController.text.isNotEmpty) {
      final success = await analysis.analyzeVideo(_urlController.text);
      if (success) {
        // We stay on this screen now, as it will update live
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Analysis Failed')),
        );
      }
    }
  }

  Widget _buildStatsGrid(AnalysisProvider analysis) {
    final result = analysis.currentResult;
    final forecast = result?.stats.engagementForecast ?? {};
    final growthProb = forecast['growth_probability'] != null 
        ? '${(forecast['growth_probability'] * 100).toStringAsFixed(2)}%' 
        : '0%';

    return Row(
      children: [
        _statCard('POSITIVE FEEDBACK', '${result?.stats.positive ?? 0}', Colors.greenAccent, Icons.sentiment_very_satisfied_rounded),
        const SizedBox(width: 20),
        _statCard('TOXIC CONTENT', '${result?.stats.toxicityCount ?? 0}', Colors.redAccent, Icons.coronavirus_rounded),
        const SizedBox(width: 20),
        _statCard('SPAM SUPPRESSED', '${result?.stats.spamCount ?? 0}', Colors.blueAccent, Icons.android_rounded),
        const SizedBox(width: 20),
        _statCard('INFLUENCERS', '${result?.influencers.length ?? 0}', Colors.orangeAccent, Icons.star_rounded),
        const SizedBox(width: 20),
        _statCard('GROWTH FORECAST', growthProb, Colors.deepPurpleAccent, Icons.trending_up),
      ],
    );
  }

  Widget _statCard(String label, String value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF0F121E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF1E2235)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 25),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Color(0xFF4A4E69), fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildMainAnalysisArea(AnalysisProvider analysis) {
    if (analysis.currentResult == null) {
      return Container(
        height: 400,
        decoration: BoxDecoration(
          color: const Color(0xFF0F121E),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF1E2235)),
        ),
        child: const Center(child: Text('No active analysis', style: TextStyle(color: Colors.grey))),
      );
    }
    return PremiumAnalysisView(result: analysis.currentResult!);
  }

  Widget _buildRightPanel(AnalysisProvider analysis) {
    return Column(
      children: [
        _buildEmotionGrid(analysis),
        const SizedBox(height: 30),
        _buildHighImpactFeedback(analysis),
        const SizedBox(height: 30),
        _buildRecentScans(analysis),
      ],
    );
  }

  Widget _buildHighImpactFeedback(AnalysisProvider analysis) {
    final influencers = analysis.currentResult?.influencers ?? [];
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
                Icon(Icons.forum_outlined, color: Colors.blueAccent, size: 20),
                SizedBox(width: 10),
                Text('HIGH-IMPACT FEEDBACK', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            if (influencers.isEmpty)
              const Center(child: Text('No high-impact feedback found', style: TextStyle(color: Colors.grey, fontSize: 12))),
            ...influencers.take(3).map((inf) => _feedbackItem(
              inf['author'] ?? 'User', 
              inf['text'] ?? '', 
              inf['likes'] ?? 0
            )).toList(),
         ],
       ),
    );
  }

  Widget _feedbackItem(String user, String comment, int likes) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(user, style: const TextStyle(color: Colors.blueAccent, fontSize: 13), overflow: TextOverflow.ellipsis)),
              Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.orangeAccent, size: 12),
                  const SizedBox(width: 4),
                  Text('$likes', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              )
            ],
          ),
          const SizedBox(height: 6),
          Text(comment, style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildEmotionGrid(AnalysisProvider analysis) {
     final emotions = analysis.currentResult?.emotions ?? {};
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
            const Text('EMOTION GRID', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 1.4,
              children: [
                _emotionTile('ANGRY', '${emotions['Angry'] ?? 0}', Icons.sentiment_very_dissatisfied, Colors.redAccent),
                _emotionTile('CONFUSED', '${emotions['Confused'] ?? 0}', Icons.help_outline, Colors.purpleAccent),
                _emotionTile('EXCITED', '${emotions['Excited'] ?? 0}', Icons.bolt, Colors.amberAccent),
                _emotionTile('FUNNY', '${emotions['Funny'] ?? 0}', Icons.sentiment_satisfied_rounded, Colors.blueAccent),
                _emotionTile('HAPPY', '${emotions['Happy'] ?? 0}', Icons.sentiment_very_satisfied, Colors.greenAccent),
                _emotionTile('NEUTRAL', '${emotions['Neutral'] ?? 0}', Icons.sentiment_neutral, Colors.grey),
              ],
            )
         ],
       ),
     );
  }

  Widget _emotionTile(String label, String value, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF070912),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color.withOpacity(0.7), size: 20),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Color(0xFF4A4E69), fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildRecentScans(AnalysisProvider analysis) {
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
            const Text('Recent Scans', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ...analysis.history.take(5).map((item) => _scanItem(item)).toList(),
         ],
       ),
    );
  }

  Widget _scanItem(item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFF070912),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.videoTitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text('2/24/2026', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              item.stats.avgScore.toStringAsFixed(2),
              style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
