import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config.dart';
import '../models/puzzle.dart';

const String _systemPrompt = '''
你是一个推理谜题场景改编助手。

你的任务是将3道推理谜题改编为指定风格，规则如下：

【必须保留不变】
- 所有已知条件（时间、地点限制、客观事实）
- 三个人的核心陈述内容和逻辑关系
- 正确答案
- 解析的推理逻辑

【可以改变】
- 人名（甲乙丙改为符合场景风格的名字）
- 地点名称
- 物品名称
- 开头的背景描述和氛围
- 提问方式的措辞（但意思不变）

【场景风格参考】
- 现代都市：现代人名，公司/小区/商场，手机/监控/门禁卡
- 古代中国：古代人名，客栈/府邸/茶馆，油灯/账本/铜锁
- 校园：学生人名，教室/图书馆/宿舍，课本/手机/学生证
- 西方庄园：英式人名，庄园/书房/马厩，烛台/管家账本/羽毛笔

【输出格式】严格按JSON格式输出，不要加markdown代码块：
{"cases":[{"id":1,"difficulty":"极低","title":"","background":"","known_facts":[""],"statements":[{"name":"","text":""},{"name":"","text":""},{"name":"","text":""}],"question":"","options":["","",""],"answer_index":0,"explanation":""},{"id":2,"difficulty":"低","title":"","background":"","known_facts":[""],"statements":[{"name":"","text":""},{"name":"","text":""},{"name":"","text":""}],"question":"","options":["","",""],"answer_index":0,"explanation":""},{"id":3,"difficulty":"中","title":"","background":"","known_facts":[""],"statements":[{"name":"","text":""},{"name":"","text":""},{"name":"","text":""}],"question":"","options":["","",""],"answer_index":0,"explanation":""}]}
''';

const String _userPromptTemplate = '''
请将以下3道谜题改编为【{scene}】风格：

---
案件1极低难度
标题：谁在说谎？
背景：晚上10:30，保安在核对三个人的说法。
已知：花园10:00后关闭；花园里的灯全部熄灭。
陈述：
甲：我当时在花园长椅旁看手机。
乙：我只在花园外面打电话，没进去。
丙：我路过门口时，看见乙站在外面。
问题：谁在说谎？
选项：A.甲 B.乙 C.丙
答案：A.甲
解析：花园10:00后已经关闭，10:30不可能还在里面的长椅旁活动。乙和丙的说法都只涉及花园外，不和已知条件冲突。所以说谎的人是甲。

---
案件2低难度
标题：哪里出了矛盾？
背景：一家小店失窃后，老板询问了三个人。
已知：正门是唯一出入口；正门在8:07被锁上；到8:20才重新打开。
陈述：
甲：我8:10才从正门进店。
乙：我8:05看见丙还站在柜台边。
丙：我8:00就离开了，之后没再回来。
问题：哪一句话最有问题？
选项：A.甲的话 B.乙的话 C.丙的话
答案：A.甲的话
解析：正门是唯一出入口，8:07到8:20之间是锁着的。甲却说自己8:10才从正门进店，与客观记录直接冲突。

---
案件3中等难度
标题：谁最可疑？
背景：一名男子死在书房，警方已确认基本情况。
已知：死亡时间在9:00到9:15；房间主灯是关着的；只有书桌上的台灯亮着；窗帘拉着，外面看不进来。
陈述：
甲：我9:10路过门口，透过门缝看见他正在桌前写字。
乙：我9:00左右一直在厨房，没去书房。
丙：我9:15之后才进书房，那时他已经倒在地上。
问题：谁最可疑？
选项：A.甲 B.乙 C.丙
答案：A.甲
解析：书房主灯关着，窗帘也拉着，只靠书桌台灯，不可能让门外的人透过门缝清楚看到死者正在写字。甲却描述了一个在当时条件下难以观察到的细节。
''';

Future<List<PuzzleCase>> generatePuzzles(String scene) async {
  final userPrompt = _userPromptTemplate.replaceAll('{scene}', scene);
  final response = await http.post(
    Uri.parse('$baseUrl/chat/completions'),
    headers: {
      'Authorization': 'Bearer $apiKey',
      'Content-Type': 'application/json',
    },
    body: jsonEncode({
      'model': model,
      'messages': [
        {'role': 'system', 'content': _systemPrompt},
        {'role': 'user', 'content': userPrompt},
      ],
      'temperature': 0.7,
    }),
  );

  if (response.statusCode != 200) {
    throw Exception('API错误: ${response.statusCode}');
  }

  final data = jsonDecode(utf8.decode(response.bodyBytes));
  String content = data['choices'][0]['message']['content'] as String;
  // strip markdown code fences if present
  content = content.trim();
  if (content.startsWith('```')) {
    content = content.replaceAll(RegExp(r'^```[a-z]*\n?', multiLine: false), '');
    content = content.replaceAll(RegExp(r'```$', multiLine: false), '').trim();
  }
  try {
    final parsed = jsonDecode(content);
    return (parsed['cases'] as List)
        .map((c) => PuzzleCase.fromJson(c))
        .toList();
  } catch (e) {
    throw Exception('案件数据解析失败，请重试');
  }
}
