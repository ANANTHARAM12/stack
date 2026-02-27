class SentimentStats {
  final int positive;
  final int neutral;
  final int sad;
  final int bad;
  final double avgScore;
  final int toxicityCount;
  final int spamCount;
  final Map<String, dynamic> topicTrends;
  final Map<String, dynamic> engagementForecast;

  SentimentStats({
    required this.positive,
    required this.neutral,
    required this.sad,
    required this.bad,
    required this.avgScore,
    this.toxicityCount = 0,
    this.spamCount = 0,
    this.topicTrends = const {},
    this.engagementForecast = const {},
  });

  factory SentimentStats.fromJson(Map<String, dynamic> json) {
    // Handle both direct stats and nested distribution
    final dist = json['sentiment_distribution'] ?? json;
    return SentimentStats(
      positive: dist['positive'] ?? dist['pos'] ?? 0,
      neutral: dist['neutral'] ?? dist['neu'] ?? 0,
      sad: dist['sad'] ?? 0,
      bad: dist['bad'] ?? 0,
      avgScore: (json['avg_score'] ?? json['sentiment_score'] ?? json['avg'] ?? 0.0).toDouble(),
      toxicityCount: json['toxicity_count'] ?? 0,
      spamCount: json['spam_count'] ?? 0,
      topicTrends: Map<String, dynamic>.from(json['topic_trends'] ?? {}),
      engagementForecast: Map<String, dynamic>.from(json['engagement_forecast'] ?? {}),
    );
  }
}

class AnalysisResult {
  final String videoTitle;
  final String videoId;
  final int viewCount;
  final String thumbnail;
  final int totalComments;
  final SentimentStats stats;
  final String summary;
  final Map<String, dynamic> emotions;
  final List<String> suggestions;
  final List<dynamic> influencers;
  final List<String> impactAnalysis;
  final List<String> spamSamples;

  AnalysisResult({
    required this.videoTitle,
    required this.videoId,
    required this.viewCount,
    required this.thumbnail,
    required this.totalComments,
    required this.stats,
    required this.summary,
    this.emotions = const {},
    this.suggestions = const [],
    this.influencers = const [],
    this.impactAnalysis = const [],
    this.spamSamples = const [],
  });

  factory AnalysisResult.fromJson(Map<String, dynamic> json) {
    final detail = json['detail'] ?? json;
    
    // Extract stats properly
    final statsJson = detail['stats'] ?? {
      'sentiment_distribution': json['sentiment_distribution'],
      'sentiment_score': json['sentiment_score']
    };

    return AnalysisResult(
      videoTitle: json['video_title'] ?? detail['video_title'] ?? '',
      videoId: json['video_id'] ?? detail['video_id'] ?? '',
      viewCount: json['view_count'] ?? detail['view_count'] ?? 0,
      thumbnail: json['thumbnail'] ?? detail['thumbnail'] ?? '',
      totalComments: json['total_comments'] ?? (detail['comments']?.length ?? 0),
      stats: SentimentStats.fromJson(statsJson),
      summary: detail['summary'] ?? '',
      emotions: Map<String, dynamic>.from(detail['emotions'] ?? {}),
      suggestions: List<String>.from(detail['suggestions'] ?? []),
      influencers: List<dynamic>.from(detail['influencers'] ?? []),
      impactAnalysis: List<String>.from(detail['impact_analysis'] ?? []),
      spamSamples: List<String>.from(detail['spam_samples'] ?? []),
    );
  }
}
