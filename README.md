# 奇门遁甲排盘解盘工具

一个基于 Flutter 的奇门遁甲手动排盘与 AI 解盘 MVP，面向 Windows 和 Android 试用。

## 当前 MVP 功能

- 基础信息录入：姓名、性别、占事、地点、公历时间、起局方式、干支、节气等。
- 九宫格手动排盘：固定九宫布局，可编辑八神、九星、八门、天盘、地盘、隐干和备注。
- AI 解盘聊天区：
  - 默认 Mock 模式，无需 API Key 即可体验流程。
  - 支持 Anthropic Messages API。
  - 支持 OpenAI-compatible `/chat/completions` 接口。
- 设置页：配置 Provider、Base URL、API Key、模型名、Max Tokens 和系统提示词。
- 本地保存：自动保存当前盘面和 AI 设置。

## 暂未包含

- 自动排盘算法。
- 农历、节气、干支、旬空自动计算。
- 历史案例库。
- Markdown 渲染和流式输出。
- 导出图片 / Markdown / PDF。

## 运行

```bash
flutter pub get
flutter run
```

验证：

```bash
flutter analyze
flutter test
```

## Anthropic 配置

在设置页选择 `Anthropic Messages API`：

- Base URL：`https://api.anthropic.com/v1/messages`
- Model：`claude-opus-4-8`
- API Key：填写你自己的 Anthropic API Key

MVP 使用非流式 HTTP 调用，请求头包括：

- `Content-Type: application/json`
- `x-api-key: <apiKey>`
- `anthropic-version: 2023-06-01`

## OpenAI-compatible 配置

在设置页选择 `OpenAI Compatible`：

- Base URL：填写兼容服务的完整 chat completions endpoint，例如 `https://example.com/v1/chat/completions`
- Model：填写供应商模型名
- API Key：填写供应商 Key

请求使用：

- `Authorization: Bearer <apiKey>`
- `Content-Type: application/json`
- `stream: false`

## API Key 安全提示

当前 MVP 会把 API Key 保存在本机偏好设置中，适合个人本地试用。生产环境不建议把供应商 API Key 直接放在 Flutter 客户端；更安全的方式是：

```text
Flutter App -> 自建后端代理 -> Anthropic / 其他模型供应商
```

后端代理负责保存 API Key、限流、审计和脱敏。

## 免责声明

本工具输出内容仅作传统文化学习和交流参考，不应作为医疗、法律、投资等专业决策依据。
