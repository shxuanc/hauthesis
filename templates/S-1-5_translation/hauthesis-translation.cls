%%
%% This is file `hauthesis-translation.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `translation-cls')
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
\ProvidesClass{hauthesis-translation}
[2027/01/01 2.0.1 Huai'an University Foreign-Language Translation]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

%% 必需宏包
\usepackage{geometry}
\geometry{a4paper,top=2.5cm,bottom=2.5cm,left=2.8cm,right=2.7cm,bindingoffset=0.3cm,headsep=20pt}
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
%%\usepackage{ifthen}

%% 设置页眉、页脚样式
\pagestyle{fancy}
\fancyhf{}
%%\fancyhead[C]{\songtiBF\zihao{2}\textcolor[rgb]{.5,.5,.5}{}}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0mm}
\fancyfoot[C]{\thepage}
\setcounter{page}{0}

%% 定义大边框（注释保留）
%%\fancypage{
%%  \ifnum\value{page}>0
%%    \ifnum\value{page}<\LastPageNum
%%      \setlength{\fboxsep}{0pt}   %文字与边框间距
%%      \setlength{\fboxrule}{1pt}  %边框粗细
%%      \setlength{\shadowsize}{0pt}%边框阴影
%%      \shadowbox                  % 画边框
%%    \else
%%      \def\emptybox##1{##1}
%%      \emptybox
%%    \fi
%%  \else
%%    \def\emptybox##1{##1}
%%    \emptybox
%%  \fi
%%}{}
%%
%%\AddToShipoutPictureBG{
%%  \ifnum\value{page}>0
%%    \begin{tikzpicture}[overlay,remember picture]
%%        \draw[line width=1.01pt,black]
%%        ($(current page.south west) + (2.5cm,2.54cm)$) rectangle
%%        ($(current page.north east) + (-2.5cm,-2.54cm)$);
%%    \end{tikzpicture}
%%  \fi
%%}

%% 定义横线（注释保留）
%%\newcommand{\myhrule}[4]{%-4mm -4mm 5mm -3pt
%%  \par\vspace{#1}
%%  \noindent\hspace*{#2}
%%  \rule{\dimexpr\textwidth+#3}{0.5pt}
%%  \par\vspace{#4}
%%}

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
\newcommand{\EnglishTranslation}{
  \vspace*{\baselineskip}
  %\vspace*{10pt}
  \thispagestyle{empty}
  \begin{center}
    {\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}\\[2.5em]
    {\heiti\fontsize{26pt}{32.5pt}\selectfont 毕业设计（论文）外文资料翻译}\\[6.5em]
    \kaishu\zihao{3}
    \begin{tblr}{
        colspec = {
          Q[b,j,wd=2.5cm]
          Q[b,c,wd=3.4cm]
          Q[b,c,wd=2.2cm]
          Q[b,c,wd=4.2cm]
        },
        colsep=6pt,
        row{1-Z} = {ht=0.92cm, abovesep=10pt, belowsep=0pt},
        hspan = minimal,
        vspan = minimal,
      }

      % 姓名、学号
      \kaishuBF 学生姓名： & \YourName &
      \kaishuBF 学\hspace{1em}号： & \YourNumber \\
      \cline{2-2}\cline{4-4}

      % 学院
      \kaishuBF 学\hspace{2em}院： & \SetCell[c=3]{b,c}\YourCollege & & \\
      \cline{2-4}

      % 专业
      \kaishuBF 专\hspace{2em}业： & \SetCell[c=3]{b,c}\YourMajor & & \\
      \cline{2-4}

      % 论文出处（两行）
      \kaishuBF\scalebox{1.0}[1]{外文出处}： & \SetCell[c=3]{b,c}\EnglishFromA & & \\
      \cline{2-4}
      \kaishu\scalebox{0.9}[1]{(用外文写)}\rule{0pt}{20pt} & \SetCell[c=3]{b,c}\EnglishFromB & &
      \\
      \cline{2-4}

      % 附件
      \kaishuBF\scalebox{1.0}[1]{附\hspace{2em}件}： &
      \SetCell[c=3]{b,c}1.外文资料翻译译文；2.外文原文。 & & \\
      \cline{2-4}

    \end{tblr}

    \par\songti\linespread{1}\fontsize{14pt}{27.3pt}\selectfont
    %\vspace{\baselineskip}
    \vspace*{18mm}
    \begin{tblr}{
        colspec = {Q[h,j,wd=0.95\textwidth]},
        hlines = {0pt}, hline{1,Z} = {1pt},
        vlines = {1pt}, vline{1,Z} = {1pt},
        row{1} = {ht=4.8cm, abovesep=5pt, belowsep=5pt},
        row{Z} = {ht=1.5cm, abovesep=5pt, belowsep=5pt},
        hspan = minimal,
        vspan = minimal,
      }
      %\vspace{-\baselineskip}
      \par\vspace{0mm}\noindent\songti 指导老师评语：
      \par\vspace{1mm}\hspace{2em}\ReviewTranslatedPaper\\
      \par\vspace{1mm}\hspace{12em}指导老师（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\SupervisorSignatureA}{\SupervisorSignatureB}}}$
      \par\vspace{1mm}\hspace{20em}\ReviewYear\hspace{0.5em}年\hspace{0.5em}\ReviewMonth\hspace{0.5em}月\hspace{0.5em}\ReviewDay\hspace{0.5em}日
    \end{tblr}
  \end{center}
  \par\vspace{-2mm}\hspace*{-1em}\fontsize{12pt}{12pt}\selectfont{\songtiBF 注}{\songti：请将该封
  面与附件装订成册。}

  % 附件1：外文资料翻译译文
  \newpage
  \par\vspace{-\baselineskip}
  \noindent\songtiBF\fontsize{16pt}{20pt}\selectfont
  附件1：外文资料翻译译文

  \par\vspace{9mm}
  \songtiBF\fontsize{12pt}{15pt}\selectfont
  \TranslatedPaper

  % 附件2：外文资料翻译原文
  \newpage
  \par\vspace{-\baselineskip}
  \noindent
  \songtiBF\fontsize{16pt}{20pt}\selectfont
  附件2：外文原文（复印件）

  \par\vspace{9mm}
  \normalsize\songti
  \OriginalPaper

  \ifnum\IfInsertOrigPDF=1
    \includepdf[pages=-]{\OrigEP}
  \fi

}
\clearpage
\endinput
%%
%% End of file `hauthesis-translation.cls'.
