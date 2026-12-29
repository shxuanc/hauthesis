%%
%% This is file `hauthesis-proposal-defense.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `proposal-defense-cls')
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
\ProvidesClass{hauthesis-proposal-defense}
[2027/01/01 2.0.1 Huai'an University Proposal Defense Record]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

\RequirePackage{geometry}
\geometry{a4paper,top=2.5cm,bottom=2.5cm,left=2.8cm,right=2.7cm,bindingoffset=0.3cm,headsep=20pt}
\RequirePackage{amssymb}
\RequirePackage{tabularray}
\RequirePackage{array}
\RequirePackage{graphicx}
\RequirePackage{tcolorbox}
\tcbuselibrary{breakable}
\setmainfont{Times New Roman}
\pagestyle{empty}

\newCJKfontfamily{\songtiBF}{SimSun}[FakeBold=2.0]
\newCJKfontfamily{\kaishuBF}{KaiTi}[FakeBold=2.0]
\newCJKfontfamily{\heitiBF}{SimHei}[FakeBold=2.0]

\newcommand{\OpenReport}{%
  \vspace*{\baselineskip}
  %\vspace*{10pt}
  \thispagestyle{empty}
  \par\noindent
  \zihao{5}
  序号：$\underline{~~~\SeqNum~~~}$
  \begin{center}
    {\heiti\zihao{-2}淮安大学\YourCollege}\\[1.25em]
    {\heiti\zihao{-2}本科生毕业设计（论文）开题答辩记录表}\\[0.5em]
    \songti\fontsize{10.5pt}{13.125pt}\selectfont
    \newlength{\colwidth}
    \setlength{\colwidth}{\dimexpr \textwidth - 12\tabcolsep \relax}

    \begin{tblr}{
        width = \textwidth,
        colspec = {
          Q[m,c,wd=0.15\colwidth]
          Q[m,c,wd=0.25\colwidth]
          Q[m,c,wd=0.10\colwidth]
          Q[m,c,wd=0.15\colwidth]
          Q[m,c,wd=0.10\colwidth]
          Q[m,c,wd=0.10\colwidth]
          Q[m,c,wd=0.15\colwidth]
        },
        hlines = {0.5pt}, hline{1,Z} = {1pt},
        vlines = {0.5pt}, vline{1,Z} = {1pt},
        colsep=5.75pt,
        row{1-Z} = {ht=0.4cm, abovesep=2.5pt, belowsep=2.5pt},
        hspan = minimal,
        vspan = minimal, % vline{1-Z} = {4}{},
      }
      班~~级 & \YourClass & 姓~~名 & \YourName & 学~~号 &
      \SetCell[c=2]{m,c} \YourNumber & \\
      课题名称 & \SetCell[c=6]{m,c} \ProjectTitle & & & & & \\
      答辩组成员 & \SetCell[c=4]{m,c} \Members & & & & 记~~录 & \Recorder
    \end{tblr}
  \end{center}

  \par\vspace{4mm}\noindent\songtiBF\fontsize{12pt}{12pt}\selectfont 答辩记录
  \par\vspace{-8pt}
  \begin{tcolorbox}[
      breakable,
      height=16.4cm,
      width=\dimexpr\textwidth+13.5pt\relax,
      colframe=black,
      colback=white,
      boxrule=1pt,
      sharp corners,
      left=5pt, right=5pt, top=5pt, bottom=5pt,
      fontupper=\songti\linespread{1}\fontsize{10.5pt}{20.475pt}\selectfont
    ]
    \Records
  \end{tcolorbox}

  \par\vspace{0pt}
  \noindent\songti\fontsize{10.5pt}{11pt}\selectfont
  \hfill 日期：\OpenYear 年 \OpenMonth 月 \OpenDay 日
}
\clearpage
\endinput
%%
%% End of file `hauthesis-proposal-defense.cls'.
