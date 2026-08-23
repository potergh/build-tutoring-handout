# 家教讲义制作 Skill

将教师的真实教学经验、LaTeX 模板和本地题库加工为可重复使用的初中物理、化学讲义。

它不会直接跳到“生成全文”，而是先与教师确认教学边界、学生易错点、惯用讲法、重点题型和练习强度，再完成题库筛选、题源记录、题图 OCR、双版本排版、编译和逐页检查。

## 能做什么

- 教学经验访谈与教学约定卡
- 章节覆盖矩阵
- 本地教材、试卷和题库检索
- 例题与随堂练习分层
- 题图提取、OCR 与来源记录
- 同一 LaTeX 母版生成学生版和教师版
- XeLaTeX 编译与 PDF 视觉质检

## 仓库内容

```text
build-tutoring-handout/
├── SKILL.md
├── agents/openai.yaml
├── references/
├── assets/latex/
├── examples/density-demo/
└── scripts/
```

- `assets/latex/physics-handout-template.tex`：可复用的物理讲义母版。
- `assets/latex/physics-handout-template.pdf`：母版默认学生版预览。
- `examples/density-demo/`：原创“质量与密度”迷你演示，含学生版和教师版 PDF。
- `scripts/compile.ps1`：编译所有公开样例。
- `scripts/clean.ps1`：删除 LaTeX 中间文件，但保留 PDF。

## 安装

克隆仓库后，将整个目录放到 Codex Skills 目录：

```text
%USERPROFILE%\.codex\skills\build-tutoring-handout
```

也可以在 Codex 中提供 GitHub 仓库地址并请求安装该 Skill。

## 使用示例

```text
使用 $build-tutoring-handout 制作讲义。

模板：你的 LaTeX 模板路径
题库：你的本地题库路径
章节：八年级物理——质量与密度
输出：目标章节目录
```

Skill 会先询问实际教学经验。教师确认方向后，它再开始生产讲义。

## 编译公开样例

需要安装 TeX Live。脚本会先从 `PATH` 查找 `xelatex`，找不到时再检查 Windows 常见盘符下的 `texlive` 目录：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\compile.ps1
```

编译完成后运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\clean.ps1
```

## 发布到 GitHub

先在 GitHub 网页创建一个名为 `build-tutoring-handout` 的空仓库，不要让网页自动生成 README。然后在本目录运行：

```powershell
git config user.name "你的 GitHub 用户名"
git config user.email "你的 GitHub 邮箱或 noreply 邮箱"
git add .
git commit -m "Initial public release"
git remote add origin https://github.com/你的用户名/build-tutoring-handout.git
git push -u origin main
```

上述 `git config` 仅写入当前仓库，不修改其他项目。推送前请再次执行 `git status`，确认没有私人题库、学生信息或本地讲义成品进入提交。

## 隐私与版权

本仓库仅包含工作流程、原创模板和原创演示内容，不包含教材扫描件、考试题库、学生信息或私人讲义成品。

使用者应确保其教材、试卷、题库和图片的使用符合当地法律、许可条款和版权要求。不要在未获得明确授权时将本地题库或学生资料上传到外部服务。

## License

MIT License。详见 [LICENSE](LICENSE)。
