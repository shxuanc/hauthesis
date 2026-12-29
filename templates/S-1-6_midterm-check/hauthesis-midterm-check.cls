%%
%% This is file `hauthesis-midterm-check.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `midterm-check-cls')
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
\ProvidesClass{hauthesis-midterm-check}
[2027/01/01 2.0.1 Huai'an University Midterm Check Form]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

%% 生成随机文本的宏包
\usepackage{lipsum}

%% 必需宏包
\usepackage{geometry}
\geometry{a4paper,left=2.8cm,right=2cm,top=2.4cm,bottom=2.54cm}
\usepackage{amssymb}
\usepackage{tabularray}
\UseTblrLibrary{booktabs}
\usepackage{array}
\usepackage{fontspec}
\setmainfont{Times New Roman}
\usepackage{graphicx}
\usepackage{makecell}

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

%% 难易度(自动打勾)
\newcommand{\ChkDifficulty}[1]{%
  \ifnum\pdfstrcmp{#1}{\Difficulty}=0√
  \fi
}

%% 工作量(自动打勾)
\newcommand{\ChkWorkLoad}[1]{%
  \ifnum\pdfstrcmp{#1}{\WorkLoad}=0√
  \fi
}

%% 外文翻译质量(自动打勾)
\newcommand{\ChkTranslationQuality}[1]{%
  \ifnum\pdfstrcmp{#1}{\TranslationQuality}=0√
  \fi
}

%% 学习态度、出勤情况(自动打勾)
\newcommand{\ChkWorkStatus}[1]{%
  \ifnum\pdfstrcmp{#1}{\WorkStatus}=0√
  \fi
}

%% 工作进度(自动打勾)
\newcommand{\ChkWorkRate}[1]{%
  \ifnum\pdfstrcmp{#1}{\WorkRate}=0√
  \fi
}

%% 中期工作汇报及解答问题情况(自动打勾)
\newcommand{\ChkMidRep}[1]{%
  \ifnum\pdfstrcmp{#1}{\MidRep}=0√
  \fi
}

%% 生成中期检查表
\newcommand{\MidChkForm}{
  \thispagestyle{empty}
  \begin{center}
    {\kaishu\zihao{1} 淮 \ \ 安  \ \ 大 \ \ 学}\\[2.25em]
    {\songtiBF\fontsize{25pt}{25pt} 毕业设计（论文）中期检查表}\\[1.75em]
    \songti\zihao{-4}
    \begin{tblr}{
        colsep=0pt,
        colspec = {
          *{01}{Q[c,m,wd=2.4cm,leftsep=3pt,rightsep=3pt]} %1
          *{01}{Q[c,m,wd=1.6cm]} %2
          *{01}{Q[c,m,wd=0.5cm]} %3
          *{01}{Q[c,m,wd=0.9cm]} %4
          *{01}{Q[c,m,wd=0.4cm]} %5
          *{01}{Q[c,m,wd=0.8cm]} %6
          *{01}{Q[c,m,wd=0.4cm]} %7
          *{01}{Q[c,m,wd=0.3cm]} %8
          *{01}{Q[c,m,wd=0.6cm]} %9
          *{01}{Q[c,m,wd=1.0cm]} %10
          *{01}{Q[c,m,wd=0.2cm]} %11
          *{01}{Q[c,m,wd=1.2cm]} %12
          *{01}{Q[c,m,wd=0.2cm]} %13
          *{01}{Q[c,m,wd=0.4cm]} %14
          *{01}{Q[c,m,wd=0.4cm]} %15
          *{01}{Q[c,m,wd=0.5cm]} %16
          *{01}{Q[c,m,wd=0.6cm]} %17
          *{01}{Q[c,m,wd=0.4cm]} %18
          *{01}{Q[c,m,wd=0.4cm]} %19
          *{01}{Q[c,m,wd=0.5cm]} %20
          *{01}{Q[c,m,wd=0.5cm]} %21
          *{01}{Q[c,m,wd=0.6cm]} %22
          *{01}{Q[c,m,wd=1.2cm,leftsep=3pt,rightsep=3pt]} %23
        },
        hlines = {0.4pt}, hline{1,Z} = {1pt},
        vlines = {0.4pt}, vline{1,Z} = {1pt},
        row{1-7,9,11} = {ht=0.99cm},
        row{12,14} = {ht=0.7cm},
        row{13} = {ht=2.7cm},
        row{15} = {ht=1.3cm},
        % row{3-4} = {ht=0.6cm},
        % row{5-8,11,12} = {ht=0.5cm, abovesep=0pt, belowsep=0pt},
        % row{9-10} = {ht=3.5cm},
        hline{13,15-17} = {0pt},
        hspan = minimal,
        vspan = minimal,
      }
      % 学生姓名、学号、指导教师
      学生姓名 & \SetCell[c=3]{c,m}\YourName &&&
      \SetCell[c=3]{c,m}学 \ 号  &&&
      \SetCell[c=5]{c,m}\YourNumber &&&&&
      \SetCell[c=6]{c,m}指导教师 &&&&&&
      \SetCell[c=5]{c,m}\SupervisorNameIn &&&&\\

      % 选题情况：难易程度、工作量
      \SetCell[r=3,c=1]{c,m}选题情况 &
      \SetCell[c=3]{c,m}课题名称 &&&
      \SetCell[c=19]{c,m}\ProjectTitle &&&&&&&&&&&&&&&&&&\\ &
      \SetCell[c=3]{c,m}难易程度 &&&
      \SetCell[c=3]{c,m}偏难 &&&
      \SetCell[c=4]{c,m}\ChkDifficulty{A} &&&&
      \SetCell[c=3]{c,m}适中 &&&
      \SetCell[c=4]{c,m}\ChkDifficulty{B} &&&&
      \SetCell[c=3]{c,m}偏易 &&&
      \SetCell[c=2]{c,m}\ChkDifficulty{C} &\\ &
      \SetCell[c=3]{c,m}工作量 &&&
      \SetCell[c=3]{c,m}较大 &&&
      \SetCell[c=4]{c,m}\ChkWorkLoad{A} &&&&
      \SetCell[c=3]{c,m}合理 &&&
      \SetCell[c=4]{c,m}\ChkWorkLoad{B} &&&&
      \SetCell[c=3]{c,m}较小 &&&
      \SetCell[c=2]{c,m}\ChkWorkLoad{C} &\\

      % 符合规范化的要求：任务书、开题报告、外文翻译质量
      \SetCell[r=3,c=1]{c,m}符合规范化的要求 &
      \SetCell[c=3]{c,m}任务书 &&&
      \SetCell[c=3]{c,m}有 &&&
      \SetCell[c=7]{c,m}√ &&&&&&&
      \SetCell[c=4]{c,m}无 &&&&
      \SetCell[c=5]{c,m}&&&&\\ &
      \SetCell[c=3]{c,m}开题报告 &&&
      \SetCell[c=3]{c,m}有 &&&
      \SetCell[c=7]{c,m}√ &&&&&&&
      \SetCell[c=4]{c,m}无 &&&&
      \SetCell[c=5]{c,m}&&&&\\ &
      \SetCell[c=3]{c,m}外文翻译质量 &&&
      \SetCell[c=2]{c,m}优 &&
      \SetCell[c=3]{c,m}\ChkTranslationQuality{A} &&&
      \SetCell[c=2]{c,m}良 && \ChkTranslationQuality{B} &
      \SetCell[c=4]{c,m}中 &&&&
      \SetCell[c=3]{c,m}\ChkTranslationQuality{C}&&&
      \SetCell[c=3]{c,m}差 &&& \ChkTranslationQuality{D} \\
%%      \SetCell[c=3]{c,m}\ChkTranslationQuality{A} &&&
%%      \SetCell[c=2]{c,m}良 &&
%%      \SetCell[c=2]{c,m}\ChkTranslationQuality{B} &&
%%      \SetCell[c=3]{c,m}中 &&&
%%      \SetCell[c=2]{c,m}\ChkTranslationQuality{C} &&
%%      \SetCell[c=3]{c,m}差 &&&
%%      \SetCell[c=2]{c,m}\ChkTranslationQuality{D} &\\

      % 学习态度、出勤情况
      \songti\fontsize{12pt}{12pt}\selectfont 学习态度、出勤情况~~~ &
      \SetCell[c=2]{c,m}好 &&
      \SetCell[c=3]{c,m}\ChkWorkStatus{A} &&&
      \SetCell[c=5]{c,m}一般 &&&&&
      \SetCell[c=4]{c,m}\ChkWorkStatus{B} &&&&
      \SetCell[c=5]{c,m}差 &&&&&
      \SetCell[c=3]{c,m}\ChkWorkStatus{C}&&\\

      % 工作进度
      工作进度 &
      \SetCell[c=2]{c,m}快 &&
      \SetCell[c=3]{c,m}\ChkWorkRate{A} &&&
      \SetCell[c=5]{c,m}按计划进行 &&&&&
      \SetCell[c=4]{c,m}\ChkWorkRate{B} &&&&
      \SetCell[c=5]{c,m}慢 &&&&&
      \SetCell[c=3]{c,m}\ChkWorkRate{C}&&\\

      % 中期工作汇报及解答问题情况
      \SetCell[c=1]{j,m}\songti\fontsize{12pt}{12pt}\selectfont
      中期工作汇报及解答问题情况 & 优 &
      \SetCell[c=3]{c,m}\ChkMidRep{A} &&&
      \SetCell[c=3]{c,m}良 &&&
      \SetCell[c=2]{c,m}\ChkMidRep{B} &&
      \SetCell[c=3]{c,m}中 &&&
      \SetCell[c=4]{c,m}\ChkMidRep{C} &&&&
      \SetCell[c=4]{c,m}差 &&&&
      \SetCell[c=2]{c,m}\ChkMidRep{D} &\\

      % 中期成绩评定
      \SetCell[c=23]{j,m}中期成绩评定：\MidScore\\

      % 指导老师意见
      \SetCell[c=23]{j,b}指导老师意见：\\
      \SetCell[c=23]{j,h}\hspace{2em}\ReviewComment\\

      % 所在专业意见
      \SetCell[c=23]{j,b}所在专业意见：\\
      \SetCell[c=23]{j,h}\hspace{2em}符合毕业设计进度，审核通过！\\
      \SetCell[c=23]{j,h}\hspace{22.3em}专业负责人（签名）：
      $\underline{\makebox[8em][c]{\hau@signatureline{\MajorSignatureA}{\MajorSignatureB}}}$\\
      \SetCell[c=23]{j,h}\hspace{30.75em}\MidYear~年~\MidMonth~月~\MidDay~日
    \end{tblr}
  \end{center}

  \clearpage
}
\endinput
%%
%% End of file `hauthesis-midterm-check.cls'.
