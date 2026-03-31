# 三案（sanan）

一个基于 Flutter 开发的推理谜题应用。  
应用通过调用大模型接口，按指定场景自动生成 3 道逻辑推理题，并支持从首页进入、选择场景、解题到结果展示的完整流程。

## 功能特点

- 多端支持：Android / iOS / Web / Windows / macOS / Linux
- 场景化出题：现代都市、古代中国、校园、西方庄园
- 题目结构化：题干、已知条件、三人陈述、选项、答案、解析
- 在线生成：通过 HTTP 调用 LLM 接口生成题目 JSON

## 技术栈

- Flutter（Dart 3）
- `http`（接口请求）

## 目录结构

```text
lib/
  main.dart                 # 应用入口
  config.dart               # API 配置（Key / Base URL / Model / 场景）
  models/
    puzzle.dart             # 题目数据模型
  services/
    llm_service.dart        # 题目生成服务
  screens/
    home_screen.dart        # 首页
    scene_screen.dart       # 场景选择页
    puzzle_screen.dart      # 答题页
    end_screen.dart         # 结果页
```

## 本地运行

### 1. 环境准备

- 安装 Flutter SDK（建议与项目 Dart 版本匹配）
- 安装对应平台开发工具（Android Studio / Xcode / 浏览器等）

### 2. 安装依赖

```bash
flutter pub get
```

### 3. 运行项目

```bash
flutter run
```

指定设备运行示例：

```bash
flutter devices
flutter run -d chrome
```

## 打包构建

```bash
# Android APK
flutter build apk --release

# Web
flutter build web

# Windows
flutter build windows
```

## 配置说明

项目当前在 `lib/config.dart` 中维护接口配置：

- `apiKey`
- `baseUrl`
- `model`
- `scenes`

建议将 `apiKey` 改为环境变量或安全配置方案，不要将真实密钥直接提交到仓库。

## 常见问题

- 接口返回异常：检查 `apiKey`、`baseUrl` 与网络连通性
- JSON 解析失败：模型输出不符合约定格式，重试或加强提示词约束
- 中文显示乱码：确认文件编码为 UTF-8

## License

如需开源，请在此处补充许可证（例如 MIT）。
