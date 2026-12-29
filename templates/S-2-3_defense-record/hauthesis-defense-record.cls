%%
%% This is file `hauthesis-defense-record.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `defense-record-cls')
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
\ProvidesClass{hauthesis-defense-record}
[2027/01/01 2.0.1 Huai'an University Defense Record Form]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

%% 必需宏包
\usepackage{geometry}
\geometry{a4paper,left=1.9cm,right=1.9cm,top=1.1cm,bottom=2cm,headsep=20pt}
\usepackage{amssymb}
\usepackage{tabularray}
\usepackage{array}
\usepackage{fontspec}
\setmainfont{Times New Roman}
\usepackage{graphicx}
\usepackage{tcolorbox}
\tcbuselibrary{breakable}
\usepackage{fancyhdr}
\usepackage{fancybox}
\usepackage{xcolor}
\usepackage{lipsum}
\usepackage{makecell}
\usepackage{enumitem}

%% 定义加粗字体
\newCJKfontfamily{\songtiBF}{SimSun}[FakeBold=2.0]
\newCJKfontfamily{\kaishuBF}{KaiTi}[FakeBold=2.0]
\newCJKfontfamily{\heitiBF}{SimHei}[FakeBold=2.0]

%% 答辩陈述评价项目自动打勾
\newcommand{\ChkStateA}[1]{\ifnum\pdfstrcmp{#1}{\StateA}=0√\fi}
\newcommand{\ChkStateB}[1]{\ifnum\pdfstrcmp{#1}{\StateB}=0√\fi}
\newcommand{\ChkStateC}[1]{\ifnum\pdfstrcmp{#1}{\StateC}=0√\fi}

%% 生成毕业答辩记录表（注：原版表头为宋体不加粗，已改为黑体不加粗）
\newcommand{\FinalReport}{
  \vspace*{\baselineskip}
  %\vspace*{10pt}
  \thispagestyle{empty}
  \par\noindent
  \zihao{5}
  序号：$\underline{~~~\SeqNum~~~}$
  \begin{center}
    {\heiti\zihao{-2}淮安大学\YourCollege}\\[1.25em]
    {\heiti\zihao{-2}本科生毕业设计（论文）毕业答辩记录表}\\[0.5em]
    \songti\fontsize{10.5pt}{13.125pt}\selectfont
    \newlength{\colwidth}
    \setlength{\colwidth}{\dimexpr \textwidth - 12\tabcolsep \relax}

    \begin{tblr}{
        width = \textwidth,
        colspec = {
          Q[m,c,wd=0.12\textwidth]
          Q[m,c,wd=0.19\textwidth]
          Q[m,c,wd=0.12\textwidth]
          Q[m,c,wd=0.13\textwidth]
          Q[m,c,wd=0.11\textwidth]
          Q[m,c,wd=0.11\textwidth]
          Q[m,c,wd=0.13\textwidth]
        },
        hlines = {0.5pt}, hline{1,Z} = {1pt},
        vlines = {0.5pt}, vline{1,Z} = {1pt},
        colsep=3pt,
        row{1-Z} = {ht=0.4cm, abovesep=0.5pt, belowsep=0.5pt},
        hspan = minimal,
        vspan = minimal, % vline{1-Z} = {4}{},
      }
      专业班级 & \YourClass & 学生姓名 & \YourName & 学~~号 &
      \SetCell[c=2]{m,c} \YourNumber & \\
      课题名称 & \SetCell[c=6]{m,c} \ProjectTitle & & & & & \\
      答辩组成员 & \SetCell[c=4]{m,c} \Members & & & & 记~~录 & \Recorder
    \end{tblr}
  \end{center}

  \par\vspace{3.6mm}\noindent\songtiBF\fontsize{12pt}{12pt}\selectfont
  一、答辩陈述评价
  \begin{center}
    \songti\fontsize{10.5pt}{10.5pt}\selectfont
    \vspace{-\baselineskip}
    \vspace{-5pt}
    \begin{tblr}{
        colspec = {
          Q[m,c,wd=0.597\textwidth]
          Q[m,c,wd=0.065\textwidth]
          Q[m,c,wd=0.065\textwidth]
          Q[m,c,wd=0.065\textwidth]
          Q[m,c,wd=0.065\textwidth]
          Q[m,c,wd=0.065\textwidth]
        },
        hlines = {0.5pt}, hline{1,Z} = {1pt},
        vlines = {0.5pt}, vline{1,Z} = {1pt},
        colsep=3pt,
        row{1-Z} = {ht=0.5cm, abovesep=2.5pt, belowsep=2.5pt},
        hspan = minimal,
        vspan = minimal,
      }
      \SetCell[r=2]{c,m}\songtiBF 评价内容 &
      \SetCell[c=4]{c,m}\songtiBF 评价等级 &&&\\ &
      \songtiBF 优 & \songtiBF 良 & \songtiBF 中 & \songtiBF 一般 & \songtiBF 差\\
      \SetCell[c=1]{j,m} 答辩论述时，能够熟悉课题的立项依据、现状及发展趋势等 &
      \ChkStateA{A} & \ChkStateA{B} & \ChkStateA{C} & \ChkStateA{D} & \ChkStateA{E} \\
      \SetCell[c=1]{j,m} 对研究课题表述思路清晰、语言表达准确、概念清楚、论点正确 &
      \ChkStateB{A} & \ChkStateB{B} & \ChkStateB{C} & \ChkStateB{D} & \ChkStateB{E} \\
      \SetCell[c=1]{j,m} 准备工作充分、具备必要的报告资料，自述时间控制恰当 &
      \ChkStateC{A} & \ChkStateC{B} & \ChkStateC{C} & \ChkStateC{D} & \ChkStateC{E} \\
    \end{tblr}
  \end{center}

\par\vspace{3.6mm}\noindent\songtiBF\fontsize{12pt}{12pt}\selectfont
二、答辩记录
  \par\vspace{-6pt}
  \begin{tcolorbox}[
      breakable,
      height=13.6cm,
      height plus=\textheight,
      width=\dimexpr\textwidth+2.5pt\relax,
      colframe=black,
      colback=white,
      boxrule=1pt,
      sharp corners,
      left=5pt, right=5pt, top=5pt, bottom=5pt,
      fontupper=\songti\fontsize{12pt}{15pt}\selectfont
    ]
    \Records
  \end{tcolorbox}

  % 避免日期单独成为下一页
  \enlargethispage{\baselineskip}
  \par\vspace{0pt}
  \noindent\songti\fontsize{10.5pt}{11pt}\selectfont
  \hspace{34.0em} 日期：\FinalYear 年 \FinalMonth 月 \FinalDay 日
}
\clearpage
\endinput
%%
%% End of file `hauthesis-defense-record.cls'.
