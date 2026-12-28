# mina-paper-reading

面向机器人 / RL / VLA / 世界模型 / 深度学习方向的 **AI Agent 交互式论文精读 Skill**。

基于 [skJack/kelip-paper-reading](https://github.com/skJack/kelip-paper-reading)（MIT License）二次定制，兼容 **Antigravity、Claude Code、Codex、Cursor** 等主流支持 `SKILL.md` 规范的 AI Agent。

---

## 核心特性（相比原版的 4 项改进）

1. **小回合讲解，语言准确直接**
   - 将一篇论文的 6+1 站进一步拆成每站 **2–3 个小回合**，每轮只讲 **1 个核心点**（约半屏到 2/3 屏）。
   - 术语先定义再使用，按步骤推导，默认不用口语化表达、拟人和比喻。
   - 遵循「要解决什么问题 → 最简单的做法为什么不够 → 作者怎么做 → 代入小数字计算」的讲解顺序，大图先用 `crop.py` 裁成局部逐块发。
2. **视觉优先，禁用纯文本字符画**
   - 论文原图先 `read_file` 看过再内嵌发送。
   - 信息流、张量流和数值跟踪**禁止 ASCII 字符画**：有内嵌可视化工具的 Agent（如 Antigravity、Claude 桌面端）用紧凑的内嵌图；其他环境用 Mermaid 流程图或 Markdown 表格。
3. **强制源码核对 + 代码 ↔ 论文差异表**
   - 有官方仓库时，在架构、训练、数据、信息流与例子站强制核对源码，明确区分「论文写的 / 代码里看到的」，自动维护 `精读笔记.md` 里的「代码 ↔ 论文」差异表。
4. **站末自测 + 1 分钟全文总结 + 脚本修复**
   - 每整站收尾附 **1 道一两句话能答的概念/因果小问题**（可答可跳过）；整篇读完自动输出「1 分钟能讲给别人听」的全文总结。
   - 修复了 `scripts/extract_figures.py` 在不同 PyMuPDF 版本下 `Rect.get_area()` 报错的兼容性问题。

---

## 快速安装（一次克隆，全 Agent 共用）

依赖：Python 3 + [PyMuPDF](https://pymupdf.readthedocs.io/)（`pip install -r requirements.txt`）。

```bash
git clone https://github.com/Minashiki/mina-paper-reading.git
cd mina-paper-reading
pip install -r requirements.txt
./install.sh
```

`install.sh` 会通过**软链接（`symlink`）**将本仓库自动挂载到本机已存在的 Agent Skills 目录：
- Antigravity：`~/.gemini/config/skills/mina-paper-reading`
- Claude Code：`~/.claude/skills/mina-paper-reading`
- Codex / 通用规范：`~/.agents/skills/mina-paper-reading`
- Cursor：`~/.cursor/skills/mina-paper-reading`

> **为什么用软链接？**
> - 你在任意一个 Agent 里微调 `SKILL.md`，改的都是同一份 Git 仓库，随时 `git commit && git push` 同步到别的电脑；
> - 你的个人画像 `profile.md` 已被 `.gitignore` 忽略（不会泄露到 GitHub），同时本机所有 Agent 通过软链接**共用同一份 `profile.md`**！

其他脚本选项：
```bash
./install.sh --all        # 即使某个 Agent 目录还不存在也一并创建并挂载
./install.sh --uninstall  # 仅移除软链接，不删除仓库与 profile.md
```

---

## 日常使用

在任意已挂载的 AI Agent 对话中直接丢论文链接或本地 PDF：

```text
/mina-paper-reading https://arxiv.org/abs/2512.08108
```
或直接说：
```text
用 mina-paper-reading 带我精读这篇论文：https://arxiv.org/abs/2512.08108
```

### 个人画像 `profile.md`
首次运行 `./install.sh` 若当前目录还没有 `profile.md`，会自动从 `profile.example.md` 复制一份供你自定义（已加入 `.gitignore`，不会提交到远程仓库）。

---

## 目录结构

```text
mina-paper-reading/
├── SKILL.md               # Skill 核心指令
├── install.sh             # 多 Agent 一键软链接安装脚本
├── profile.example.md     # 个人画像公开模板（复制为 profile.md 使用）
├── requirements.txt       # Python 依赖（pymupdf）
├── scripts/
│   ├── fetch_paper.py     # 自动拉取 PDF / LaTeX 源码 / 裁图 / 官方代码
│   ├── extract_figures.py # 从 PDF 裁出图表与缩略拼图（已修复 PyMuPDF 兼容）
│   └── crop.py            # 局部裁图 / 网格定坐标 / 裁算法与公式
└── references/
    ├── examples.md        # 各站讲解深度与格式样例
    └── notes-template.md  # 精读笔记模板
```

---

## 致谢与协议

本仓库基于 [skJack/kelip-paper-reading](https://github.com/skJack/kelip-paper-reading) 改造，遵循原项目的 **MIT License** 开源。
