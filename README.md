# HumanStar — 蒸馏人类思维模型

> 45 位世界顶级思想家的思维框架，蒸馏为 Claude Code 可用的 Skill。

## 这是什么

HumanStar 是一个 Claude Code Skill 市场包，包含：

- **45 位蒸馏专家** — 从投资大师到哲学家，每位专家的思维模型、决策启发式、表达DNA
- **nuwa（女娲）** — Skill 造人工具，输入人名自动蒸馏为可用的 Skill
- **darwin（达尔文）** — Skill 优化工具，8维度评估+自动迭代打磨
- **专家库目录** — 快速索引，按问题域匹配最佳专家

## 专家一览

### 投资/金融（10位）
巴菲特、达利欧、博格、段永平、格雷厄姆、林奇、席勒、索罗斯、塔勒布、芒格

### 创业/科技/增长（10位）
奥特曼、贝佐斯、保罗·格雷厄姆、霍夫曼、霍洛维茨、黄仁勋、黄峥、雷军、蒂尔、张一鸣

### 管理/组织（5位）
德鲁克、韦尔奇、沃斯（FBI谈判专家）、古德史密斯（高管教练）、格兰特（组织心理学）

### 科学/理性思维（8位）
道金斯、戴蒙德、费曼、平克、里德利、熊彼特、斯皮格哈尔特（贝叶斯风险）、梅多斯（系统思维）

### 行为心理学/决策（6位）
艾瑞里、迪弗洛（RCT）、卡尼曼、泰勒（助推）、德韦克（成长型思维，含育儿场景）

### 经济学/政治哲学（2位）
哈耶克、凯恩斯

### 科技/未来学（2位）
凯文·凯利、赫拉利

### 东方智慧（2位）
孙子、王阳明

## 快速安装

```bash
git clone https://github.com/josephway/humanstar.git
cd humanstar
bash install.sh
```

安装完成后，在 Claude Code 中直接提问即可激活对应专家视角。

## 使用方式

### 直接提问（自动匹配专家）

```
用塔勒布的视角分析我的投资组合风险
芒格会怎么看这个商业决策？
帮我用成长型思维重新理解团队的困境
```

### 触发关键词

每位专家都有中英文触发词，在 `SKILL.md` 的 description 中定义。例如：
- 塔勒布：`「塔勒布」「黑天鹅」「反脆弱」「taleb」`
- 芒格：`「芒格」「多元思维」「munger」「误判心理学」`
- 德韦克：`「成长型思维」「growth mindset」「表扬」「process praise」`

### 用 nuwa 蒸馏新专家

```
蒸馏瑞·达利欧
造一个纳瓦尔视角的 skill
```

### 用 darwin 优化 skill

```
用达尔文优化所有 skills
评估 voss-perspective 的质量
```

## 目录结构

```
humanstar/
├── install.sh                  # 一键安装脚本
├── experts/                    # 45 位蒸馏专家
│   ├── buffett-perspective/
│   │   ├── SKILL.md            # 核心：心智模型 + 工作流 + 表达DNA
│   │   ├── references/         # 研究资料
│   │   ├── examples/           # 对话示例
│   │   └── test-prompts.json   # 达尔文评估用
│   ├── voss-perspective/
│   ├── dweck-perspective/
│   └── ...
├── tools/
│   ├── nuwa/                   # 女娲 · Skill 造人工具
│   └── darwin/                 # 达尔文 · Skill 优化工具
├── registry/
│   └── expert_directory.md     # 专家库索引（含标签和触发词）
├── scripts/
│   ├── init-skill.sh           # 创建新 skill 的标准脚手架
│   └── verify-skill.sh         # 验证 skill 完整性
├── LICENSE
└── README.md
```

## 每个 Skill 包含什么

每个蒸馏专家的 Skill 都遵循统一结构：

| 组件 | 说明 |
|------|------|
| **心智模型** | 5-7个编号模型，每个含描述、推理步骤、关键证据、局限 |
| **回答工作流** | Agentic Protocol — 问题分类 → 分支流程 → 输出格式 |
| **决策启发式** | 6-8条可操作的决策规则 |
| **表达DNA** | 句式偏好、词汇特征、节奏感、确定性表达 |
| **反模式** | 这个视角绝对不会做什么 |
| **诚实边界** | 承认局限，不做超出能力范围的承诺 |

## 设计哲学

1. **捕捉 HOW they think，不是 WHAT they said** — 是思维操作系统，不是名言集
2. **每条建议都可以立即执行** — 不做空泛的理论阐述
3. **有检查点、有边界、有诚实声明** — 不假装万能
4. **中文为主，专有名词保留英文** — 读起来自然

## 致谢

- 所有蒸馏基于公开著作、学术论文、演讲访谈等一手资料
- Darwin Skill 框架灵感来自 Karpathy 的 autoresearch
- Nuwa Skill 基于 [花叔的 nuwa-skill](https://github.com/alchaincyf/nuwa-skill) 定制增强

## License

MIT
