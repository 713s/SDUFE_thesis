% !Mode:: "TeX:UTF-8"
\NeedsTeXFormat{LaTeX2e}[1999/12/01]
\ProvidesClass{sdufethesis}[2026/08/23 v1.3.1 Shandong University of Finance and Economics thesis template]

% 本模板以 XeLaTeX + BibTeX 为默认编译链，避免依赖未必安装的 biber。
\RequirePackage{kvoptions}
\RequirePackage{etoolbox}
\SetupKeyvalOptions{family=SDUFE,prefix=SDUFE@opt@,setkeys=\kvsetkeys}

\DeclareBoolOption[true]{twoside}
\DeclareComplementaryOption{oneside}{twoside}
\DeclareBoolOption[false]{openright}
\DeclareComplementaryOption{openany}{openright}
% 仅供不具备专有字体的 CI/开发环境；正式论文不得启用。
\DeclareBoolOption[false]{fallbackfonts}
\DeclareDefaultOption{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessKeyvalOptions*

\ifSDUFE@opt@twoside
  \ifSDUFE@opt@openright
    \LoadClass[a4paper,zihao=-4,fontset=none,twoside,openright]{ctexbook}
  \else
    \LoadClass[a4paper,zihao=-4,fontset=none,twoside,openany]{ctexbook}
  \fi
\else
  \LoadClass[a4paper,zihao=-4,fontset=none,oneside,openany]{ctexbook}
\fi

\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{sdufethesis}{This class requires XeLaTeX}{Compile the main file with XeLaTeX.}
\fi
\RequirePackage{fontspec}
\defaultfontfeatures{Ligatures=TeX}

% ----- 页面与字体 ------------------------------------------------------------
\RequirePackage{geometry}
\geometry{
  a4paper,
  top=25mm,
  bottom=25mm,
  left=30mm,
  right=25mm,
  headheight=15.3pt,
  headsep=5mm,
  % 正文下边距为 25 mm；footskip=10 mm 使页码基线距纸张下缘 15 mm。
  footskip=10mm
}

\ifSDUFE@opt@fallbackfonts
  \setmainfont{TeX Gyre Termes}%
  \setsansfont{TeX Gyre Termes}%
  \setmonofont{TeX Gyre Termes}%
  \setCJKmainfont{Noto Serif CJK SC}[AutoFakeBold=2]%
  \setCJKfamilyfont{zhsong}{Noto Serif CJK SC}[AutoFakeBold=2]%
  \setCJKfamilyfont{zhfs}{Noto Serif CJK SC}%
  \setCJKfamilyfont{zhkai}{Noto Serif CJK SC}%
  \setCJKmonofont{Noto Serif CJK SC}%
  \setCJKsansfont{Noto Sans CJK SC}[AutoFakeBold=2]%
  \setCJKfamilyfont{zhhei}{Noto Sans CJK SC}[AutoFakeBold=2]%
  \ClassWarningNoLine{sdufethesis}
    {Open-source fallback fonts are enabled; do not use this output for submission}%
\else
  \IfFontExistsTF{Times New Roman}
    {%
      % 学校要求正文西文和数字使用 Times New Roman；代码示例等字族也不例外。
      \setmainfont{Times New Roman}%
      \setsansfont{Times New Roman}%
      \setmonofont{Times New Roman}%
    }
    {%
      \setmainfont{TeX Gyre Termes}%
      \setsansfont{TeX Gyre Termes}%
      \setmonofont{TeX Gyre Termes}%
      \ClassWarningNoLine{sdufethesis}
        {Times New Roman is not installed; using TeX Gyre Termes as a fallback}%
    }
  % 正式提交时应安装学校指定的 Times New Roman；回退字体仅保证 Linux 可编译。
  \IfFontExistsTF{SimSun}
    {%
      \setCJKmainfont{SimSun}[AutoFakeBold=2]%
      \setCJKfamilyfont{zhsong}{SimSun}[AutoFakeBold=2]%
      \IfFontExistsTF{FangSong}
        {\setCJKfamilyfont{zhfs}{FangSong}\setCJKmonofont{FangSong}}
        {\setCJKfamilyfont{zhfs}{SimSun}\setCJKmonofont{SimSun}}%
      \IfFontExistsTF{KaiTi}
        {\setCJKfamilyfont{zhkai}{KaiTi}}
        {\setCJKfamilyfont{zhkai}{SimSun}}%
    }
    {%
      \setCJKmainfont{Noto Serif CJK SC}[AutoFakeBold=2]%
      \setCJKfamilyfont{zhsong}{Noto Serif CJK SC}[AutoFakeBold=2]%
      \setCJKfamilyfont{zhfs}{Noto Serif CJK SC}%
      \setCJKfamilyfont{zhkai}{Noto Serif CJK SC}%
      \setCJKmonofont{Noto Serif CJK SC}%
      \ClassWarningNoLine{sdufethesis}{SimSun is not installed; using Noto Serif CJK SC}%
    }
  \IfFontExistsTF{SimHei}
    {%
      \setCJKsansfont{SimHei}[AutoFakeBold=2]%
      \setCJKfamilyfont{zhhei}{SimHei}[AutoFakeBold=2]%
    }
    {%
      \setCJKsansfont{Noto Sans CJK SC}[AutoFakeBold=2]%
      \setCJKfamilyfont{zhhei}{Noto Sans CJK SC}[AutoFakeBold=2]%
      \ClassWarningNoLine{sdufethesis}{SimHei is not installed; using Noto Sans CJK SC}%
    }
\fi
% ctex 的 fontset=none 不创建这些传统切换命令，模板在本地明确绑定。
\providecommand{\songti}{\CJKfamily{zhsong}}
\providecommand{\heiti}{\CJKfamily{zhhei}}
\providecommand{\fangsong}{\CJKfamily{zhfs}}
\providecommand{\kaishu}{\CJKfamily{zhkai}}

\RequirePackage{setspace}
\AtBeginDocument{\setstretch{1.5}}
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}

% ----- 章节与目录 ------------------------------------------------------------
\ctexset{
  chapter = {
    name = {第\kern0pt,\kern0pt章},
    number = \arabic{chapter},
    format = {\zihao{3}\heiti\centering},
    aftername = {\quad},
    beforeskip = .5\baselineskip,
    afterskip = .5\baselineskip,
    fixskip = true
  },
  section = {
    format = {\zihao{4}\heiti\raggedright},
    % 校规要求节序号与标题之间空两个半角空格。
    aftername = {\hspace{1em}},
    beforeskip = .5\baselineskip,
    afterskip = .5\baselineskip,
    fixskip = true
  },
  subsection = {
    format = {\zihao{-4}\heiti\raggedright},
    % 校规明确二级节序号与标题之间不空格。
    aftername = {},
    beforeskip = .5\baselineskip,
    afterskip = .5\baselineskip,
    fixskip = true
  },
  subsubsection = {
    format = {\zihao{-4}\songti\raggedright},
    aftername = {},
    beforeskip = .5\baselineskip,
    afterskip = .5\baselineskip,
    fixskip = true
  },
  paragraph = {
    format = {\zihao{-4}\songti\raggedright},
    aftername = {},
    beforeskip = .5\baselineskip,
    afterskip = .5\baselineskip,
    fixskip = true,
    runin = false
  }
}

\RequirePackage{tocloft}
% 学校层级：1.1、1.1.1、（1）、①；目录只列到 1.1.1。
\setcounter{secnumdepth}{4}
\setcounter{tocdepth}{2}
\renewcommand{\thesubsubsection}{（\arabic{subsubsection}）}
\renewcommand{\theparagraph}{\protect\sdufecirclednumber{\value{paragraph}}}
\ctexset{contentsname={目\quad 录}}
% tocloft 的标题段落前没有 \noindent；用不可丢弃的空盒保证左右胶水对称。
\renewcommand{\cfttoctitlefont}{\null\hfill\zihao{-2}\heiti}
\renewcommand{\cftaftertoctitle}{\hfill\null}
\setlength{\cftbeforechapskip}{.5\baselineskip}
\renewcommand{\cftchapfont}{\zihao{-4}\heiti}
\renewcommand{\cftchapleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftchappagefont}{\normalfont}
\renewcommand{\cftsecfont}{\zihao{-4}\songti}
\setlength{\cftsecindent}{1.5em}
\renewcommand{\cftsubsecfont}{\zihao{5}\heiti}
\setlength{\cftsubsecindent}{3em}

% ----- 页眉页脚 --------------------------------------------------------------
\makeatletter
\newcommand{\sdufetitle}[1]{\gdef\@sdufetitle{#1}}
\def\@sdufetitle{山东财经大学博士学位论文}
\renewcommand{\chaptermark}[1]{\markboth{第\thechapter 章\quad #1}{}}
\makeatother

\RequirePackage{fancyhdr}
\makeatletter
\newcommand{\sdufe@headrule}{%
  \hrule height 1pt\relax
  \vskip 1pt\relax
  \hrule height .4pt\relax
}
\fancypagestyle{fancy}{%
  \fancyhf{}
  \fancyhead[CE]{\zihao{5}\songti\sdufetitletext}
  \fancyhead[CO]{\zihao{5}\songti\leftmark}
  \fancyfoot[C]{\zihao{5}\songti\thepage}
  \renewcommand{\headrule}{\sdufe@headrule}
}
\fancypagestyle{plain}{%
  \fancyhf{}
  \fancyhead[CE]{\zihao{5}\songti\sdufetitletext}
  \fancyhead[CO]{\zihao{5}\songti\leftmark}
  \fancyfoot[C]{\zihao{5}\songti\thepage}
  \renewcommand{\headrule}{\sdufe@headrule}
}
% 封面文件载入后会把标题写入 \@sdufetitle；此间接宏可安全用于页眉。
\newcommand{\sdufetitletext}{\@sdufetitle}
\makeatother

% ----- 数学、图表与脚注 ------------------------------------------------------
\RequirePackage{amsmath,amssymb,amsthm,amsfonts,bm}
\newcommand*{\me}{\ensuremath{\mathrm{e}}}
\newcommand*{\mi}{\ensuremath{\mathrm{i}}}
\newcommand*{\dif}{\ensuremath{\,\mathrm{d}}}
\newcommand*{\VEC}[1]{\ensuremath{\boldsymbol{#1}}}
\newcommand*{\MATRIX}[1]{\ensuremath{\mathsf{#1}}}
\numberwithin{equation}{chapter}
\renewcommand{\theequation}{\thechapter.\arabic{equation}}

\RequirePackage{graphicx}
\graphicspath{{figures/}{figure/}{pictures/}{picture/}{pic/}{pics/}{image/}{images/}}
\RequirePackage{booktabs,longtable,array}
\RequirePackage{caption}
\DeclareCaptionFont{sdufeFive}{\zihao{5}}
% “图1-1”“表1-1”内部不留空格；编号和题名之间由 labelsep 留一格。
\DeclareCaptionLabelFormat{sdufe}{#1\kern0pt#2}
\captionsetup{
  font=sdufeFive,
  labelfont=bf,
  textfont=bf,
  labelformat=sdufe,
  labelsep=space,
  justification=centering
}
% table 的浮动体初始化会重置字号；用局部标志在其 tabular 真正开始时设置。
\makeatletter
\newif\ifsdufe@tablefloat
\AtBeginEnvironment{table}{\sdufe@tablefloattrue}
\AtEndEnvironment{table}{\sdufe@tablefloatfalse}
\AtBeginEnvironment{tabular}{%
  \ifsdufe@tablefloat\singlespacing\zihao{5}\songti\fi
}
\makeatother
% longtable 在环境起始后另开分组，普通环境钩子会被其内部初始化覆盖；
% caption 会在文档开始时调整 longtable，因此在其钩子之后包装列格式入口。
\makeatletter
\AtBeginDocument{%
  \let\sdufe@LT@array\LT@array
  \def\LT@array[#1]#2{%
    \singlespacing\zihao{5}\songti
    \sdufe@LT@array[#1]{#2}%
  }%
}
\makeatother
% longtable 的后续页在 \endfirsthead 后使用此命令重复题名并加“（续表）”。
\newcommand{\sdufecontinuedcaption}[1]{\caption[]{#1（续表）}}
\numberwithin{figure}{chapter}
\numberwithin{table}{chapter}
\renewcommand{\thefigure}{\thechapter-\arabic{figure}}
\renewcommand{\thetable}{\thechapter-\arabic{table}}
\makeatletter
\newcommand{\figcaption}{\def\@captype{figure}\caption}
\newcommand{\tabcaption}{\def\@captype{table}\caption}
\makeatother

\RequirePackage[perpage,bottom]{footmisc}
\IfFontExistsTF{Noto Sans Symbols 2}
  {\newfontfamily\SDUFECircledFont{Noto Sans Symbols 2}}
  {\newfontfamily\SDUFECircledFont{DejaVu Sans}}
\newcommand{\sdufecirclednumber}[1]{%
  \ifcase#1\relax
  \or {\SDUFECircledFont\char"2460}%
  \or {\SDUFECircledFont\char"2461}%
  \or {\SDUFECircledFont\char"2462}%
  \or {\SDUFECircledFont\char"2463}%
  \or {\SDUFECircledFont\char"2464}%
  \or {\SDUFECircledFont\char"2465}%
  \or {\SDUFECircledFont\char"2466}%
  \or {\SDUFECircledFont\char"2467}%
  \or {\SDUFECircledFont\char"2468}%
  \or {\SDUFECircledFont\char"2469}%
  \or {\SDUFECircledFont\char"246A}%
  \or {\SDUFECircledFont\char"246B}%
  \or {\SDUFECircledFont\char"246C}%
  \or {\SDUFECircledFont\char"246D}%
  \or {\SDUFECircledFont\char"246E}%
  \or {\SDUFECircledFont\char"246F}%
  \or {\SDUFECircledFont\char"2470}%
  \or {\SDUFECircledFont\char"2471}%
  \or {\SDUFECircledFont\char"2472}%
  \else (\number#1)\fi
}
\renewcommand{\thefootnote}{\protect\sdufecirclednumber{\value{footnote}}}

% ----- 摘要 ------------------------------------------------------------------
\newcommand{\cnabstractname}{摘要}
\newcommand{\enabstractname}{Abstract}
\newcommand{\cnkeywordsname}{关键词}
\newcommand{\enkeywordsname}{Key words}

\newenvironment{cnabstract}{%
  \clearpage
  \pagestyle{fancy}\thispagestyle{fancy}
  \markboth{摘要}{}
  \phantomsection
  \addcontentsline{toc}{chapter}{摘要}
  \begin{spacing}{1}\begin{center}\zihao{3}\heiti 摘\quad 要\end{center}\end{spacing}
  \vspace{.5\baselineskip}
  \zihao{-4}\songti
  \setlength{\parindent}{2em}
}{\par}
\newcommand{\cnkeywords}[1]{%
  \par\vspace{.5\baselineskip}\noindent
  {\zihao{-4}\heiti\cnkeywordsname：}#1\par
}

\newenvironment{enabstract}{%
  \clearpage
  \pagestyle{fancy}\thispagestyle{fancy}
  \markboth{Abstract}{}
  \phantomsection
  \addcontentsline{toc}{chapter}{Abstract}
  \begin{spacing}{1}\begin{center}\zihao{3}\bfseries Abstract\end{center}\end{spacing}
  \vspace{.5\baselineskip}
  \zihao{-4}\rmfamily
  \setlength{\parindent}{2em}
}{\par}
\newcommand{\enkeywords}[1]{%
  \par\vspace{.5\baselineskip}\noindent
  {\zihao{-4}\bfseries\enkeywordsname: }#1\par
}

% ----- 无编号章节、附录与 BibTeX ------------------------------------------------
\newcommand{\sdufechapter}[1]{%
  \clearpage
  \phantomsection
  \markboth{#1}{}
  \chapter*{#1}
  \addcontentsline{toc}{chapter}{#1}
}

\newcommand{\sdufeappendix}{%
  \appendix
  \ctexset{
    chapter = {
      name = {附录\kern0pt,},
      number = \Alph{chapter},
      format = {\zihao{3}\heiti\centering},
      aftername = {\quad},
      beforeskip = .5\baselineskip,
      afterskip = .5\baselineskip,
      fixskip = true
    }
  }
  \renewcommand{\thefigure}{\thechapter.\arabic{figure}}
  \renewcommand{\thetable}{\thechapter.\arabic{table}}
  \renewcommand{\theequation}{\thechapter\arabic{equation}}
  \renewcommand{\chaptermark}[1]{\markboth{附录\thechapter\quad ##1}{}}
}

\RequirePackage[super,square,sort&compress]{natbib}
\setlength{\bibsep}{0pt}
\AtBeginEnvironment{thebibliography}{\zihao{-4}\songti\setstretch{1.5}}
\renewcommand{\bibsection}{\sdufechapter{\bibname}}

\makeatletter
\renewcommand{\bibname}{参考文献}
\makeatother

% ----- 交叉引用 --------------------------------------------------------------
\RequirePackage[colorlinks=false,hidelinks]{hyperref}
\hypersetup{unicode=true,bookmarksopen=true}
% natbib 的 super 选项已使所有 \cite 为上标方括号；保留旧接口。
\newcommand{\upcite}[1]{\cite{#1}}

\endinput
