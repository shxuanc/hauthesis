%%
%% This is file `hauthesis-defense-score.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `defense-score-cls')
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
\ProvidesClass{hauthesis-defense-score}
[2027/01/01 2.0.1 Huai'an University Defense Score Form]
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

%% 毕业答辩评分表
\newcommand{\FinalScoreForm}{
  \thispagestyle{empty}
  \begin{center}
    {\heiti\fontsize{18pt}{24pt}\selectfont 淮安大学\hspace{0.75em}\YourCollege}\\[2em]
    {\heiti\fontsize{18pt}{24pt}\selectfont 本科生毕业设计（论文）毕业答辩评分表}\\[0.75em]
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
        row{1-4} = {ht=0.84cm, abovesep=1pt, belowsep=1pt},
        row{6,8,13} = {ht=0.93cm, abovesep=1pt, belowsep=1pt},
        row{5,7,9-12} = {ht=1.25cm, abovesep=1pt, belowsep=1pt},
        row{14} = {ht=0.99cm, abovesep=1pt, belowsep=1pt},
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

      %答辩组信息
      \heiti\fontsize{12pt}{12pt}\selectfont 答辩组成员 &
      \SetCell[c=4]{c,m}\songti\fontsize{12pt}{12pt}\selectfont \Members &&&&
      \heiti\fontsize{12pt}{12pt}\selectfont 记\hspace{0.5em}录 &
      \songti\fontsize{12pt}{12pt}\selectfont \Recorder\\

      %评分表头
      \heiti\fontsize{12pt}{12pt}\selectfont 评价项目 &
      \SetCell[c=3]{c,m} \heiti\fontsize{12pt}{12pt}\selectfont 评价内容 &&&
      \heiti\fontsize{12pt}{12pt}\selectfont 满\hspace{0.5em}分 &
      \heiti\fontsize{12pt}{12pt}\selectfont 实际得分 &
      \heiti\fontsize{12pt}{12pt}\selectfont 小\hspace{0.5em}计\\

      %文献调查与论证：第1项
      \SetCell[r=2]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{文献调查与论证\\（10分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      答辩论述时，能熟悉课题的立项依据、现状及发展趋势 &&& 5 & \CAa &
      \SetCell[r=2]{c,m}\CA \\&

      %文献调查与论证：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      准备工作充分、具备必要的报告资料 &&& 5 & \CAb & \\

      %设计与过程分析：第1项
      \SetCell[r=2]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{设计与过程分析\\（30分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      熟悉研究方案并能够实施，体现本专业基本训练内容 &&& 15 & \CBa &
      \SetCell[r=2]{c,m}\CB \\&

      %设计与过程分析：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      方案设计合理、论证充分、结论严谨、推导正确 &&& 15 & \CBb & \\

      %分析与解决复杂问题：第1项
      \SetCell[r=3]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{分析与解决复杂\\问题\\（40分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      对研究课题表述思路清晰、语言表达准确、概念清楚、
      论点正确 &&& 10 & \CCa &
      \SetCell[r=3]{c,m}\CC \\&

      %分析与解决复杂问题：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      回答问题简明准确、有理论依据、基本概念清楚，
      在规定的时间内完成答辩汇报 &&& 15 & \CCb & \\&

      %分析与解决复杂问题：第3项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      能综合运用所学知识并结合应用解答问题，
      体现出解决复杂工程问题的能力 &&& 15 & \CCc & \\

      %论文（设计）质量：第1项
      \SetCell[r=2]{c,m}\heiti\fontsize{12pt}{12pt}\selectfont
      \makecell{论文（设计）\\质量\\（20分）} &
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      论文格式规范、结构严谨、文理通顺、用语准确、
      图表清晰 &&& 15 & \CDa &
      \SetCell[r=2]{c,m}\CD\\&

      %论文（设计）质量：第2项
      \SetCell[c=3]{j,m}\songti\fontsize{11pt}{11pt}\selectfont
      设计工作量饱满，有应用价值 &&& 5 & \CDb & \\

      %合计
      \SetCell[c=4]{c,m}\songtiBF\fontsize{12pt}{12pt}\selectfont
      合\hspace{0.75em}计 &&&& 100 &
      \SetCell[c=2]{c,m}\SumC &
\end{tblr}
\end{center}
%%\par\vskip 0pt plus 0pt minus 0pt

\par\vspace{0cm}\noindent\hspace{0.75em}
\songtiBF\fontsize{12pt}{12pt}\selectfont
 毕业设计成绩汇总：

\begin{center}
  \songtiBF\fontsize{12pt}{12pt}\selectfont
  \begin{tblr}{
        colsep=0pt,
        colspec = {
          *{01}{Q[c,m,wd=2.0cm,leftsep=3pt,rightsep=3pt]} %1
          *{01}{Q[c,m,wd=2.0cm,leftsep=3pt,rightsep=3pt]} %2
          *{01}{Q[c,m,wd=2.0cm,leftsep=3pt,rightsep=3pt]} %3
          *{01}{Q[c,m,wd=2.9cm,leftsep=3pt,rightsep=3pt]} %4
          *{01}{Q[c,m,wd=2.0cm,leftsep=1pt,rightsep=1pt]} %5
          *{01}{Q[c,m,wd=2.9cm,leftsep=3pt,rightsep=3pt]} %6
          *{01}{Q[c,m,wd=2.0cm,leftsep=3pt,rightsep=3pt]} %7
        },
        hlines = {0.5pt}, hline{1,Z} = {1pt},
        vlines = {0.5pt}, vline{1,Z} = {1pt},
        row{1-2} = {ht=0.99cm, abovesep=1pt, belowsep=1pt},
        hspan = minimal,
        vspan = minimal,
      }
      单项成绩 & 指导教师 & \ScoreA & 评阅教师 & \ScoreB & 答辩 & \ScoreC \\
      总成绩 & \FinalScore &
      \SetCell[c=5]{c,m} 等级：
      优秀（\ChkFinalGrade{A}）
      良好（\ChkFinalGrade{B}）
      中等（\ChkFinalGrade{C}）
      及格（\ChkFinalGrade{D}）
      不及格（\ChkFinalGrade{E}）
  \end{tblr}
\end{center}

\par\vspace{0.2cm}\noindent\hspace{0.75em}\songti\fontsize{9pt}{9pt}\selectfont
 注：
\begin{itemize}[leftmargin=2.5em,rightmargin=1em,topsep=-0.1mm,itemsep=-1mm,labelsep=0pt]
    \item[1、]总评成绩中，
     指导教师评分占30\%，评阅人评分占30\%，答辩小组评分占40\%。
    \item[2、] 90分（含）以上为优秀，80分（含）$\sim$ 89分为良好，
     70分（含）$\sim$ 79分为中等，60分（含）$\sim$ 69分为及格，60分以下为不及格，
     在等级后打√。
\end{itemize}

\par\vspace{0.75cm}\hspace{0.5em}\songtiBF\fontsize{10.5pt}{10.5pt}\selectfont
 答辩组组长（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\DefenseChairSignatureA}{\DefenseChairSignatureB}}}$%
\hfill\songti\fontsize{10.5pt}{10.5pt}\selectfont
 日期：\YearC~年~\MonthC~月~\DayC~日~~~\,

\clearpage
}
\endinput
%%
%% End of file `hauthesis-defense-score.cls'.
