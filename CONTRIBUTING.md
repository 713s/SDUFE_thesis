# 贡献指南

感谢改进本模板。提交 issue 或 pull request 前，请先确认问题来自模板，而不是论文内容、字体安装或 TeX 环境差异。

## 本地验证

1. 安装 XeLaTeX、BibTeX、Poppler 工具和 `ripgrep`。
2. 安装 SimSun、SimHei 和 Times New Roman 等规定字体。
3. 运行：

```bash
./verify-template.sh
```

该命令必须无未定义引用、Overfull、Underfull、缺字或字体回退警告。

无专有字体的开发环境可以运行：

```bash
SDUFE_ALLOW_FONT_FALLBACK=1 ./verify-template.sh
```

兼容模式只用于确认源码可编译，不能代替正式字体核验。

## 提交内容

- 尽量提供最小可复现的 `.tex` 片段、完整错误文本、TeX Live 版本和操作系统。
- 修改格式规则时，请给出学校公开文件中的条款或页面依据。
- 新增功能应同时更新 README、相关测试和变更记录。
- 不要提交学生个人信息、未公开论文、学校系统截图、专有字体或其他无再分发授权的文件。
- 不要提交生成的 `main.pdf` 或 LaTeX 中间文件。

提交 pull request 即表示你有权按项目许可证提供相应贡献。
