# 山东财经大学博士学位论文 LaTeX 模板

> [!IMPORTANT]
> 本项目是社区维护的非官方模板，不代表山东财经大学发布、认可或背书。正式提交前，请以学校和培养单位当期文件为准，并人工核对论文内容、打印与装订结果。
>
> codex 协助完成，欢迎讨论反馈。

![模板中文封面预览](docs/images/cover-preview.png)

这是一个面向 Linux、使用 XeLaTeX + BibTeX 的山东财经大学博士学位论文模板。当前示例默认学科为经济学门类下的财政学博士，培养单位为财政税务学院。

当前版本：`v1.3.1`。逐项实现情况和验证边界见[格式审计](docs/format-audit.md)。

## 快速开始

需要安装 TeX Live、XeLaTeX、BibTeX 和中文字体。进入项目目录后运行：

```bash
./build.sh all
```

构建顺序为 `XeLaTeX → BibTeX → XeLaTeX → XeLaTeX`，输出 `main.pdf`，并清理中间文件。

常用命令：

| 命令 | 用途 |
|---|---|
| `./build.sh build` | 编译示例论文 |
| `./build.sh clean` | 清理中间文件，保留 PDF |
| `./build.sh all` | 编译后清理中间文件 |
| `./verify-template.sh` | 使用规定字体执行严格发布核验 |

## 字体

正式输出应安装并使用：

- SimSun（宋体）和 SimHei（黑体）；
- Times New Roman Regular、Bold、Italic、Bold Italic；
- FangSong（仿宋）和 KaiTi（楷体，用到相应内容时）。

Linux Mint 可通过微软 Core Fonts 包安装 Times New Roman：

```bash
sudo apt update
sudo apt install ttf-mscorefonts-installer
sudo fc-cache -f
```

SimSun、SimHei 等字体应从合法来源自行安装，本仓库不分发专有字体。检查当前匹配结果：

```bash
fc-match SimSun
fc-match SimHei
fc-match 'Times New Roman'
pdffonts main.pdf
```

缺少规定字体时，模板会使用 Noto CJK 和 TeX Gyre Termes 试编译并给出警告；这种输出只适合开发检查，不能作为正式提交版本。

GitHub Actions 使用开源兼容字体运行 CI，并上传当次构建的 `main.pdf` artifact。CI 通过只表示源码可编译、结构检查通过，不表示规定字体核验通过。维护者发布前仍须在安装规定字体的环境运行：

```bash
./verify-template.sh
```

## 已实现的主要规则

- A4；上、下、右边距 25 mm，左边距 30 mm。
- 装订顺序：中文封面、英文封面、题名页、声明、中文摘要、英文摘要、目录、正文、参考文献、附录、攻读学位期间取得的学术成果、致谢。
- 封面、题名页和声明不编页码；摘要和目录使用连续小写罗马数字；正文至致谢使用连续阿拉伯数字。
- 中文正文小四号宋体，西文和数字小四号 Times New Roman，1.5 倍行距，段前段后为 0。
- 标题层级依次为“第1章”“1.1”“1.1.1”“（1）”“①”；目录列到 `1.1.1`。
- 摘要起启用五号宋体页眉；奇数页为当前章标题，偶数页为论文题目；页眉双线，页码五号宋体居中。
- 图表按章编号为“图1-1”“表1-1”，图题在图下、表题在表上；公式编号为 `(1.1)`。
- 附录为“附录A”，附录图表编号为 `A.1`，附录公式编号为 `(A1)`。
- 普通表格和跨页表格均使用五号宋体、单倍行距；提供跨页“（续表）”题名命令。
- 脚注按页重新编号并使用带圈数字；正文引用为上标方括号，参考文献按首次引用顺序排列。
- 本地 GB/T 7714—2015 数字顺序制样式支持常见文献类型，条目末尾不加结束符。

学校规范与参考论文不一致时，以学校规范为准。

## 默认财政学元数据

封面信息集中在 `contents/info.tex`：

```latex
\classification{F810}              % 中图分类号示例，应按具体题目核对
\disciplinecode{79071}             % GB/T 13745—2009：财政学
\studentid{370202030001LW}         % 37＋020203＋四位序号＋LW
\degreelevel{经济学博士}
\major{财政学}                     % 山东财经大学博士专业代码 020203
\faculty{财政税务学院}
\facultyen{Public Finance and Taxation}
```

论文编号中的 `0001` 只是可编译的四位示例序号，正式稿必须替换为研究生院统一编发的序号。`F810` 只是财政理论方向的中图分类号示例，具体论文应根据主题重新核对。

作者、导师、题目、研究方向、日期、摘要、正文、文献、成果和致谢也都是演示内容，正式使用时必须替换。

## 项目结构

```text
main.tex                       主控文件和装订顺序
sdufethesis.cls               正文、标题、页眉页脚、图表、脚注等版式
sdufe-cover.def                中文封面、英文封面、题名页
sdufe-statement.def            独创性声明和使用授权声明
sdufe-gbt7714-2015.bst        GB/T 7714—2015 数字顺序制 BibTeX 样式
contents/                      示例论文内容和元数据
figures/                       校名题字和用户图片
tests/longtable.tex            跨页表回归测试
docs/format-audit.md           格式审计和发布验证记录
docs/sources.md                资源来源与公开发布边界
.github/workflows/build.yml    GitHub Actions 编译检查
build.sh                       Linux 构建脚本
verify-template.sh             严格/CI 发布核验脚本
```

`main.pdf` 是生成文件，已加入 `.gitignore`；GitHub Actions 会将每次 CI 的 PDF 作为 workflow artifact 保存。

## 标题层级

```latex
\chapter{章标题}             % 第1章  章标题
\section{节标题}             % 1.1  节标题
\subsection{条标题}          % 1.1.1条标题
\subsubsection{下一级标题}   % （1）下一级标题
\paragraph{再下一级标题}     % ①再下一级标题
```

## 图表和跨页表

普通图表使用标准 `figure`、`table` 和 `\caption`。引用时写成 `图\ref{fig:key}`、`表\ref{tab:key}`，不要在“图/表”和编号之间手工加空格。

跨页表使用 `longtable`；第二页及以后用 `\sdufecontinuedcaption` 自动添加“（续表）”：

```latex
\begin{longtable}{ccc}
  \caption{财政收支统计}\label{tab:fiscal-long}\\
  \toprule
  年份 & 财政收入 & 财政支出 \\
  \midrule
\endfirsthead
  \sdufecontinuedcaption{财政收支统计}\\
  \toprule
  年份 & 财政收入 & 财政支出 \\
  \midrule
\endhead
  \bottomrule
\endfoot
  2024 & 100 & 120 \\
\end{longtable}
```

## 引用与参考文献

正文使用 `\cite{key}` 或兼容接口 `\upcite{key}`，两者均生成上标方括号引用。引用标记应放在相应标点之前。BibTeX 样式负责排版，不负责判断文献元数据是否真实完整。

## 依据

- [山东财经大学《博士、硕士学位论文写作规范（修订稿）》](https://site.sdufe.edu.cn/info/1041/2075.htm)
- [GB/T 13745—2009 官方标准信息](https://openstd.samr.gov.cn/bzgk/std/newGbInfo?hcno=4C13F521FD6ECB6E5EC026FCD779986E)
- [山东财经大学财政学博士专业代码及培养单位](https://spft.sdufe.edu.cn/search1.jsp?currentnum=86&newskeycode2=&searchScope=0&wbtreeid=1032)
- [财政税务学院官方英文名称](https://en.spft.sdufe.edu.cn/School_Introduction.htm)
- [GB/T 7714 BibTeX 样式上游](https://github.com/zepinglee/gbt7714-bibtex-style)

## 贡献与发布

- 提交问题或修改前请阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。
- 维护者发布新版本时使用 [docs/releasing.md](docs/releasing.md) 中的清单。
- 版本变化记录见 [CHANGELOG.md](CHANGELOG.md)。

## 许可证与权利边界

原创模板代码和文档采用 [MIT License](LICENSE)。本地 BibTeX 样式、校名题字、预览图及字体不一定适用 MIT 许可证，详见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) 和[资源来源说明](docs/sources.md)。

本项目不保证通过任何特定年份或版本的学校论文格式检测系统。
