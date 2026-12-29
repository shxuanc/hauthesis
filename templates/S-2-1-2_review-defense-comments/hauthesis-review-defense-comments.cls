%%
%% This is file `hauthesis-review-defense-comments.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `review-defense-comments-cls')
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
\ProvidesClass{hauthesis-review-defense-comments}
[2027/01/01 2.0.1 Huai'an University Review and Defense Comments]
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

%% 图片签名（每个签名支持两张图片）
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
\newcommand{\CommentBC}{
  \vspace*{-0.75\baselineskip}
  \thispagestyle{empty}
  \begin{center}
   {\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}\\[1.5em]
   {\heiti\fontsize{22pt}{25pt}\selectfont 毕~业~设~计（论~文）评~语}\\[0.5em]
    \songti\fontsize{14pt}{17.5pt}\selectfont
    \SetTblrDefault{rowsep=0pt, abovesep=0pt, belowsep=0pt}
    \begin{tblr}{
        colspec = {Q[h,j,wd=0.95\textwidth]},
        hlines = {0pt}, hline{3} = {0.5pt}, hline{1,Z} = {1pt},
        vlines = {1pt}, vline{1,Z} = {1pt},
        row{1} = {ht=10cm, abovesep=5pt, belowsep=5pt},
        row{2} = {ht=1.5cm, abovesep=5pt, belowsep=5pt},
        row{3} = {ht=6cm, abovesep=5pt, belowsep=5pt},
        row{4} = {ht=1.5cm, abovesep=5pt, belowsep=5pt},
        hspan = minimal,
        vspan = minimal,
      }
      %\vspace{-\baselineskip}
      \par\vspace{0mm}\noindent\songti\fontsize{14pt}{23pt}\selectfont 评阅老师评语：
      \par\vspace{3mm}\hspace{2em}\ReviewerComment\\
      \par\vspace{1mm}\hspace{0em}评阅老师（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\ReviewerSignatureA}{\ReviewerSignatureB}}}$
      \par\vspace{1mm}\hspace{23em}
      \YearB\hspace{0.25em}年\hspace{0.25em}%
      \MonthB\hspace{0.25em}月\hspace{0.25em}%
      \DayB\hspace{0.25em}日\\
      \par\vspace{0mm}\noindent\songti\fontsize{14pt}{23pt}\selectfont%
      答辩委员会（小组）评语：
      \par\vspace{3mm}\hspace{2em}\FinalComment\\
      \par\vspace{1mm}\hspace{0em}答辩委员会（小组）负责%
      人（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\DefenseChairSignatureA}{\DefenseChairSignatureB}}}$
      \par\vspace{1mm}\hspace{23em}
      \YearC\hspace{0.25em}年\hspace{0.25em}%
      \MonthC\hspace{0.25em}月\hspace{0.25em}%
      \DayC\hspace{0.25em}日
    \end{tblr}
  \end{center}

}
\clearpage
\endinput
%%
%% End of file `hauthesis-review-defense-comments.cls'.
