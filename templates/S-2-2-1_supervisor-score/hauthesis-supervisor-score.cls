%%
%% This is file `hauthesis-supervisor-score.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `supervisor-score-cls')
%% 
%% This is a generated file.
%% Copyright (C) 2026 by ShixuanCheng
%% 
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3c
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%%    https://www.latex-project.org/lppl.txt
%% and version 1.3c or later is part of all distributions of LaTeX
%% version 2008 or later.
%% 
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hauthesis-supervisor-score}
[2027/01/01 2.0.1 Huai'an University Supervisor Score Form]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

%% 生成随机文本的宏包
\usepackage{lipsum}

%% 必需宏包
\usepackage{geometry}
\geometry{%
  a4paper,
  left=1.8cm,right=1.3cm,top=1.8cm,bottom=1.4cm,
  headsep=0.8cm,footskip=0.8cm
}
\usepackage{amssymb}
\usepackage{tabularray}
\UseTblrLibrary{booktabs}
\usepackage{array}
\usepackage{fontspec}
\setmainfont{Times New Roman}
\usepackage{graphicx}
\usepackage{makecell}
\usepackage{pgfplotstable,xfp,siunitx}
\usepackage{enumitem}

%% 评分数据读取：三级回退，保证任何环境都能编译
%%   第1级 Excel 直读：\TableDir/#1.xlsx（本机需装 MS Office，且编译加 --shell-escape）
%%   第2级 CSV 直读 ：\TableDir/#1.csv （Excel/WPS 里另存为 CSV(UTF-8)，无需 Office COM）
%%   第3级 手填评分 ：主文件中的 \def\XX{数值} 兜底（\ifscoreread 为假时生效）
\newif\ifscoreread
\scorereadfalse
\newcommand\xlsread[1]{%
  % 第1级：调用 Excel COM 将 xlsx/xls 的第一张表另存为 TempExcel.csv
  \immediate\write18{%
    Powershell -c "
    $e=New-Object -ComObject Excel.Application;
    $e.DisplayAlerts=0;
    $e.Visible=0;
    $f=Test-Path \TableDir/#1.xlsx;
    if($f){%
      $p=(Resolve-Path \TableDir/#1.xlsx).Path
    }%
    else{%
      $p=(Resolve-Path \TableDir/#1.xls).Path
    };
  $w=$e.Workbooks.Open($p);
  $w.Sheets(1).SaveAs((Resolve-Path .).Path+'/TempExcel.csv',6);
  $w.Close();
  $e.Quit();"
  }%
  % 第2级：直接读取score-table.csv
  \IfFileExists{TempExcel.csv}{%
    \pgfplotstableread[header=false,col sep=comma]{TempExcel.csv}\data
    \scorereadtrue
    \immediate\write18{Powershell -c "Remove-Item TempExcel.csv -Force"}%
  }{%
    \IfFileExists{\TableDir/#1.csv}{%
      \pgfplotstableread[header=false,col sep=comma]{\TableDir/#1.csv}\data
      \scorereadtrue
    }{%
      \scorereadfalse
      \PackageWarning{hyit}{未读到评分数据：\TableDir/#1.xlsx 或 .csv 均不可用，已改用手填评分}%
    }%
  }%
}

%% 定义加粗字体
\newCJKfontfamily{\songtiBF}{SimSun}[FakeBold=2.0]
\newCJKfontfamily{\kaishuBF}{KaiTi}[FakeBold=2.0]
\newCJKfontfamily{\heitiBF}{SimHei}[FakeBold=2.0]

%% 图片签名（支持两张图片）
\newcommand{\hau@signature}[1]{%
  \includegraphics[height=0.03\textwidth]{#1}%
}
\newcommand{\hau@signatureline}[2]{%
  \ifdefined#1
  \ifx#1\@empty\else
  \hau@signature{#1}%
  \fi
  \fi
  \ifdefined#2
  \ifx#2\@empty\else
  \hspace{9pt}\hau@signature{#2}%
  \fi
  \fi
}

%%保留(至多)两位小数
\sisetup{
    round-mode=places,
    round-precision=2,
    zero-decimal-to-integer
}
%%\newcommand\smartnum[1]{\num{\fpeval{#1}}}
\newcommand\smartnum[1]{\fpeval{round((#1)*100)/100}}
%%\newcommand\smartnum[1]{\fpeval{trunc(round((#1)*100)/100)}}

%% 指导教师评分：手填（仅留作备用）
%%\def\AAa{} % 文献调查与论证：第1项实际得分（满分5分）
%%\def\AAb{} % 文献调查与论证：第2项实际得分（满分5分）
%%\def\AAc{} % 文献调查与论证：第3项实际得分（满分5分）
%%\def\AAd{} % 文献调查与论证：第4项实际得分（满分5分）
%%\def\ABa{} % 分析、解决复杂工程问题：第1项实际得分（满分10分）
%%\def\ABb{} % 分析、解决复杂工程问题：第2项实际得分（满分15分）
%%\def\ABc{} % 分析、解决复杂工程问题：第3项实际得分（满分10分）
%%\def\ABd{} % 分析、解决复杂工程问题：第4项实际得分（满分15分）
%%\def\ACa{} % 论文规范与沟通：第1项实际得分（满分5分）
%%\def\ACb{} % 论文规范与沟通：第2项实际得分（满分10分）
%%\def\ACc{} % 论文规范与沟通：第3项实际得分（满分5分）
%%\def\ADa{} % 项目管理：实际得分（满分10分）
%%\def\AA{}  % 文献调查与论证：总实际得分（满分20分）
%%\def\AB{}  % 分析、解决复杂工程问题：总实际得分（满分50分）
%%\def\AC{}  % 论文规范与沟通：总实际得分（满分20分）
%%\def\AD{}  % 指导教师评分：总实际得分（满分100分）

%% 指导教师评分表
\newcommand{\SupervisorScoreForm}{
  \thispagestyle{empty}
  \begin{center}
    {\heiti\fontsize{18pt}{24pt}\selectfont 淮安大学\hspace{0.75em}\YourCollege}\\[2em]
    {\heiti\fontsize{18pt}{24pt}\selectfont 本科生毕业设计（论文）指导教师评分表}\\[0.75em]
     \songti\fontsize{12pt}{12pt}\selectfont
    \begin{tblr}{
        colsep=0pt,
        colspec = {
          *{01}{Q[c,m,wd=2.9cm,leftsep=3pt,rightsep=3pt]} %1
          *{01}{Q[c,m,wd=3.0cm,leftsep=3pt,rightsep=3pt]} %2
          *{01}{Q[c,m,wd=2.1cm,leftsep=3pt,rightsep=3pt]} %3
          *{01}{Q[c,m,wd=2.5cm,leftsep=3pt,rightsep=3pt]} %4
          *{01}{Q[c,m,wd=1.9cm,leftsep=1pt,rightsep=1pt]} %5
          *{01}{Q[c,m,wd=1.8cm,leftsep=3pt,rightsep=3pt]} %6
          *{01}{Q[c,m,wd=1.6cm,leftsep=3pt,rightsep=3pt]} %7
        },
        hlines = {0.5pt}, hline{1,Z} = {1pt},
        vlines = {0.5pt}, vline{1,Z} = {1pt},
        row{1-5} = {ht=0.84cm, abovesep=1pt, belowsep=1pt},
        row{6,15,16} = {ht=0.88cm, abovesep=1pt, belowsep=1pt},
        row{7-14} = {ht=1.29cm, abovesep=1pt, belowsep=1pt},
        row{17} = {ht=2.3cm, abovesep=1pt, belowsep=1pt},
        row{18} = {ht=1.1cm, abovesep=1pt, belowsep=1pt},
        hspan = minimal,
        vspan = minimal,
      }

      %学生信息
      \heiti\fontsize{12pt}{12pt}\selectfont 专业班级 &
      \songti\fontsize{12pt}{12pt}\selectfont \YourClass &
      \heiti\fontsize{12pt}{12pt}\selectfont 学生姓名 &
      \songti\fontsize{12pt}{12pt}\selectfont \YourName &
      \heiti\fontsize{12pt}{12pt}\selectfont 学\hspace{0.5em}号 &
      \SetCell[c=2]{c,m} \songti\fontsize{12pt}{12pt}\selectfont \YourNumber & \\

      %课题信息
      \heiti\fontsize{12pt}{12pt}\selectfont 课题名称 &
      \SetCell[c=6]{c,m} \songti\fontsize{12pt}{12pt}\selectfont \ProjectTitle &&&&& \\

      %校内指导教师信息
      \heiti\fontsize{12pt}{12pt}\selectfont 校内指导教师 &
      \songti\fontsize{12pt}{12pt}\selectfont \SupervisorNameIn &
      \heiti\fontsize{12pt}{12pt}\selectfont 职\hspace{0.5em}称&
      \songti\fontsize{12pt}{12pt}\selectfont \SupervisorTitleIn &
      \heiti\fontsize{12pt}{12pt}\selectfont 工作单位 &
      \SetCell[c=2]{c,m} \songti\fontsize{12pt}{12pt}\selectfont \SupervisorWhereIn & \\

      %校外指导教师信息
      \heiti\fontsize{12pt}{12pt}\selectfont 校外指导教师 &
      \songti\fontsize{12pt}{12pt}\selectfont \SupervisorNameOut &
      \heiti\fontsize{12pt}{12pt}\selectfont 职\hspace{1em}称 &
      \songti\fontsize{12pt}{12pt}\selectfont \SupervisorTitleOut &
      \heiti\fontsize{12pt}{12pt}\selectfont 工作单位 &
      \SetCell[c=2]{c,m} \songti\fontsize{12pt}{12pt}\selectfont \SupervisorWhereOut & \\

      %评分表头
      \heiti\fontsize{12pt}{12pt}\selectfont 评价项目 &
      \SetCell[c=3]{c,m} \heiti\fontsize{12pt}{12pt}\selectfont 评价内容 &&&
      \heiti\fontsize{12pt}{12pt}\selectfont 满\hspace{0.5em}分 &
      \heiti\fontsize{12pt}{12pt}\selectfont 实际得分 &
      \heiti\fontsize{12pt}{12pt}\selectfont 小\hspace{0.5em}计\\

      %文献调查与论证：第1项
      \SetCell[r=4]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{文献调查与论证\\（20分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能独立调研、查阅文献，有足够的中外文文献 &&& 5 & \AAa &
      \SetCell[r=4]{c,m}\AA \\&

      %文献调查与论证：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能准确翻译外文资料，选题恰当、术语准确、语句通顺 &&& 5 & \AAb & \\&

      %文献调查与论证：第3项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能科学地综合分析资料，提出多种方案，
      并选出合理的研究方案并撰写开题报告 &&& 5 & \AAc & \\&

      %文献调查与论证：第4项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能综合考虑社会、经济、环境、健康、安全、
      法律和文化等因素对方案进行分析论证 &&& 5 & \AAd & \\

      %分析、解决复杂工程问题：第1项
      \SetCell[r=4]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{分析、解决 \\ 复杂工程问题\\（50分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      独立工作能力强，能够根据课题进展情况，
      主动、及时对设计方案进行实施或改进 &&& 10 & \ABa &
      \SetCell[r=4]{c,m}\AB \\&

      %分析、解决复杂工程问题：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能对课题进行理论及应用分析，
      立论正确、论据充分、结构严谨 &&& 15 & \ABb & \\&

      %分析、解决复杂工程问题：第3项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能够熟练使用现代仪器、信息技术工具、工程工具和模拟软件，
      进行设计、仿真、调试与验证 &&& 10 & \ABc & \\&

      %分析、解决复杂工程问题：第4项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能结合工程应用，综合运用所学知识发现与解决实际问题，
      按期完成规定任务 &&& 15 & \ABd & \\

      %论文规范与沟通：第1项
      \SetCell[r=3]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{论文规范与沟通\\（20分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能就课题设计相关知识与同学、老师进行有效沟通、交流 &&& 5 & \ACa &
      \SetCell[r=3]{c,m}\AC \\&

      %论文规范与沟通：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      论文内容完整、结构合理、论述详尽、文理通顺 &&& 10 & \ACb & \\&

      %论文规范与沟通：第3项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      技术用语准确、图表规范，格式符合要求 &&& 5 & \ACc & \\

      %项目管理
      \heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{项目管理\\（10分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      课题实施过程完整，包含任务需求分析、方案选择与确定、课题实施与调试等，
      在此过程中应考虑系统性价比等因素 &&& 10 & \ADa & \ADa \\

      %合计
      \SetCell[c=4]{c,m}\songtiBF\fontsize{12pt}{12pt}\selectfont
      合\hspace{0.75em}计 &&&& 100 &
      \SetCell[c=2]{c,m}\SumA &
\end{tblr}
\end{center}
%%\par\vskip 0pt plus 0pt minus 0pt

\par\vspace{0.2cm}\hspace{1em}
\songti\fontsize{12pt}{12pt}\selectfont
 指导教师（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\SupervisorSignatureA}{\SupervisorSignatureB}}}$%
\hfill
 日期：\YearA~年~\MonthA~月~\DayA~日~~~~~

\clearpage
}
\endinput
%%
%% End of file `hauthesis-supervisor-score.cls'.
