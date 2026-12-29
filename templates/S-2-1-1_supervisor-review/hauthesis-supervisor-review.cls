%%
%% This is file `hauthesis-supervisor-review.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `supervisor-review-cls')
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
\ProvidesClass{hauthesis-supervisor-review}
[2027/01/01 2.0.1 Huai'an University Supervisor Review]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

%% 必需宏包
\usepackage{geometry}
\geometry{a4paper,left=2.8cm,right=1.8cm,top=2.5cm,bottom=2.5cm,headsep=20pt}
\usepackage{amssymb}
\usepackage{tabularray}
\usepackage{array}
\usepackage{fontspec}
\setmainfont{Times New Roman}
\usepackage{graphicx}
\usepackage{fancyhdr}
\usepackage{fancybox}
\usepackage{xcolor}
\usepackage{lipsum}
\usepackage{makecell}
\usepackage{enumitem}
\usepackage{eso-pic}
\usepackage{tikz}
\usetikzlibrary{calc}
\usepackage{pdfpages}
\pagestyle{empty}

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

%% 生成外文资料翻译
\newcommand{\CommentA}{
  \vspace*{-0.75\baselineskip}
  \thispagestyle{empty}
  \begin{center}
    {\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}\\[1.5em]
    {\heiti\fontsize{22pt}{25pt}\selectfont 毕~业~设~计（论~文）评~语}\\[2.2em]
    \songti\zihao{4}
    \begin{tblr}{
        colspec = {
          Q[b,j,wd=2.95cm]
          Q[b,c,wd=2.95cm]
          Q[b,c,wd=0.55cm]
          Q[b,r,wd=3.5cm]
          Q[b,c,wd=4.5cm]
        },
        colsep=3pt,
        row{1-Z} = {ht=0.92cm, abovesep=10pt, belowsep=0pt},
        hspan = minimal,
        vspan = minimal,
      }

      % 姓名、班级、学号
       学生姓名：& \YourName & &
       班级、学号：& \YourClass \\ \cline{2-2}\cline{5-5}
       &&&& \YourNumber \\ \cline{5-5}

      % 题目（两行）
      题\hspace{2em}目：& \SetCell[c=4]{b,c}\PaperTitleLa &&& \\
      \cline{2-5} & \SetCell[c=4]{b,c}\PaperTitleLb &&& \\ \cline{2-5}

      % 综合成绩
      综合成绩：& \SetCell[c=2]{b,c} \FinalScore &&&& \\
      \cline{2-3}

    \end{tblr}

    \par\songti\fontsize{14pt}{17.5pt}\selectfont
    \vspace*{13mm}
    \begin{tblr}{
        colspec = {Q[h,j,wd=0.95\textwidth]},
        hlines = {0pt}, hline{1,Z} = {1pt},
        vlines = {1pt}, vline{1,Z} = {1pt},
        row{1} = {ht=10cm, abovesep=5pt, belowsep=5pt},
        row{Z} = {ht=1.5cm, abovesep=5pt, belowsep=5pt},
        hspan = minimal,
        vspan = minimal,
      }
      %\vspace{-\baselineskip}
      \par\vspace{0mm}\noindent\songti\fontsize{14pt}{23pt}\selectfont 指导老师评语：
      \par\vspace{1mm}\hspace{2em}\SupervisorComment\\
      \par\vspace{1mm}\hspace{14em}指导老师（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\SupervisorSignatureA}{\SupervisorSignatureB}}}$
      \par\vspace{1mm}\hspace{23em}
      \YearA\hspace{0.25em}年\hspace{0.25em}%
      \MonthA\hspace{0.25em}月\hspace{0.25em}%
      \DayA\hspace{0.25em}日
    \end{tblr}
  \end{center}

}
\clearpage
\endinput
%%
%% End of file `hauthesis-supervisor-review.cls'.
