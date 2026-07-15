import '../../models/qimen_chart.dart';
import '../../core/utils/date_time_format.dart';

class PromptBuilder {
  const PromptBuilder();

  String buildUserPrompt({
    required QimenChart chart,
    required String userInput,
  }) {
    final question = userInput.trim().isEmpty ? chart.basicInfo.question : userInput.trim();

    return '''请根据以下用户手动录入的奇门盘面进行解盘。请注意：盘面不是由系统自动校验生成，若字段缺失或明显矛盾，请先提示可能影响判断。

【用户问题】
${_empty(question)}

【基础信息】
姓名：${_empty(chart.basicInfo.name)}
性别：${_empty(chart.basicInfo.gender)}
占事：${_empty(chart.basicInfo.purpose)}
地点：${_empty(chart.basicInfo.location)}
公历时间：${formatDateTime(chart.basicInfo.dateTime)}
农历/历法备注：${_empty(chart.basicInfo.calendarText)}
干支：${_empty(chart.basicInfo.ganZhiText)}
节气：${_empty(chart.basicInfo.jieQiText)}
起局：${_empty(chart.basicInfo.startMethod)}
遁局：${_empty(chart.basicInfo.dunType)} ${_empty(chart.basicInfo.juNumber)}
备注：${_empty(chart.basicInfo.notes)}

【九宫盘面】
${buildPalaceText(chart)}

【输出要求】
1. 先说明整体格局和关键信息是否完整。
2. 再围绕用户问题分析相关宫位、门、星、神、天盘/地盘关系。
3. 结论要清晰，并给出传统文化参考意义上的建议。
4. 不要将结果表述为医疗、法律、投资等专业决策建议。''';
  }

  String buildPalaceText(QimenChart chart) {
    return chart.palacesInDisplayOrder.map((palace) {
      return '${palace.positionLabel}：八神=${_empty(palace.deity)}，九星=${_empty(palace.star)}，八门=${_empty(palace.door)}，天盘=${_empty(palace.heavenStem)}，地盘=${_empty(palace.earthStem)}，隐干=${_empty(palace.hiddenStem)}，备注=${_empty(palace.notes)}';
    }).join('\n');
  }

  String _empty(String value) => value.trim().isEmpty ? '未填写' : value.trim();
}
