class AppConstants {
  const AppConstants._();

  static const appTitle = '奇门遁甲排盘解盘';
  static const aiSettingsKey = 'ai_settings_v1';
  static const currentChartKey = 'current_chart_v1';

  static const defaultAnthropicBaseUrl = 'https://api.anthropic.com/v1/messages';
  static const defaultAnthropicModel = 'claude-opus-4-8';
  static const defaultOpenAiCompatibleModel = 'deepseek-chat';

  static const defaultSystemPrompt = '''你是一个精通奇门遁甲的解盘助手。请基于用户手动录入的盘面进行分析。
如果盘面字段缺失，请明确说明可能影响判断。
先总结整体格局，再分析用神、门、星、神、宫位关系。
输出仅作为传统文化参考，不作为医疗、法律、投资等决策依据。''';
}
