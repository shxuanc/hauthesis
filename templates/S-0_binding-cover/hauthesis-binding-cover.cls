%%
%% This is file `hauthesis-binding-cover.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `binding-cover-cls')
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
\ProvidesClass{hauthesis-binding-cover}
[2027/01/01 2.0.1 Huai'an University Binding Cover]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

%% 必需宏包
\RequirePackage{geometry}
\geometry{%
  paperwidth=43.99cm,
  paperheight=29.7cm,
  top=1.56cm,
  bottom=1.56cm,
  left=1.04cm,
  right=1.04cm,
  nohead,
  nofoot
}
\RequirePackage{fontspec}
\setmainfont{Times New Roman}
\RequirePackage{array}
\RequirePackage{tabularray}
\RequirePackage{graphicx}
\pagestyle{empty}

%% 定义加粗字体
\newCJKfontfamily{\songtiBF}{SimSun}[FakeBold=2.0]
\newCJKfontfamily{\kaishuBF}{KaiTi}[FakeBold=2.0]
\newCJKfontfamily{\heitiBF}{SimHei}[FakeBold=2.0]

%% 胶装展开：封底 + 书脊 + 封面
\newlength{\hau@coverpanel}
\setlength{\hau@coverpanel}{\dimexpr(\textwidth-1.99cm)/2\relax}
\newlength{\hau@spinewidth}
\setlength{\hau@spinewidth}{1.99cm}

%% 书脊三部分：班级、姓名、学号；整体垂直居中，三部分之间留空
\newlength{\hau@spinegap}
\setlength{\hau@spinegap}{4cm}
\newsavebox{\hau@spinecontent}
\newsavebox{\hau@spinetmp}
\newlength{\hau@spineoffset}
%% 汉字逐字直立竖排；数字/字母部分旋转 90°
\newlength{\hau@charkern}
\setlength{\hau@charkern}{5.5pt}
\newlength{\hau@latingap}
\setlength{\hau@latingap}{0.5em}
\newif\ifhau@spinefirst
\newcommand{\hau@spineCJK}[1]{%
  \edef\hau@spineCJK@str{#1}%
  \ifx\hau@spineCJK@str\@empty\else
    \hau@spinefirsttrue
    \expandafter\@tfor\expandafter\hau@next\expandafter:\expandafter=\hau@spineCJK@str\do{%
      \ifhau@spinefirst\hau@spinefirstfalse\else\kern\hau@charkern\fi
      \hbox to \hau@spinewidth{\hss\hau@next\hss}%
    }%
  \fi
}
\newcommand{\hau@spineLatin}[1]{%
  \edef\hau@spineLatin@str{#1}%
  \ifx\hau@spineLatin@str\@empty\else
    \kern\hau@latingap
    \hbox to \hau@spinewidth{\hss\rotatebox{-90}{\hau@spineLatin@str}\hss}%
  \fi
}
\newcommand{\hau@spinegroup}[2]{%
  \vbox{%
    \offinterlineskip
    \kaishu\fontsize{14pt}{16pt}\selectfont
    \hau@spineCJK{#1}%
    \hau@spineLatin{#2}%
  }%
}
\newcommand{\hau@makespine}{%
  % 量出封面首行基线距正文顶部的距离，用于真正居中
  \sbox{\hau@spinetmp}{\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}%
  \setlength{\hau@spineoffset}{\ht\hau@spinetmp}%
  \sbox{\hau@spinecontent}{%
    \vbox{%
      \offinterlineskip
      \hau@spinegroup{\YourClassA}{\YourClassB}%
      \kern\hau@spinegap
      \hau@spinegroup{\YourName}{}%
      \kern\hau@spinegap
      \hau@spinegroup{学号}{\YourNumber}%
    }%
  }%
  \vspace*{\dimexpr(\textheight-\ht\hau@spinecontent-\dp\hau@spinecontent)/2-\hau@spineoffset\relax}%
  \usebox{\hau@spinecontent}%
}

%% 指导教师栏：支持文字或签名图片（A、B 两张可选）
\newlength{\hau@signatureheight}
\setlength{\hau@signatureheight}{0.75cm}
\newcommand{\hau@signature}[1]{%
  \includegraphics[height=\hau@signatureheight]{#1}%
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
\newcommand{\hau@coverfield}[3]{%
  \ifdefined#1
  \ifx#1\@empty
  #3%
  \else
  \hau@signatureline{#1}{#2}%
  \fi
  \else
  #3%
  \fi
}

\newcommand{\MakeBindingCover}{%
  \thispagestyle{empty}%
  \noindent
  % 左侧封底（留白）
  \begin{minipage}[t]{\hau@coverpanel}
    \mbox{}
  \end{minipage}%
  % 中间书脊
  \begin{minipage}[t]{\hau@spinewidth}
    \hau@makespine
  \end{minipage}%
  % 右侧封面
  \begin{minipage}[t]{\hau@coverpanel}
    \centering
    {\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}\\[0.95em]
    {\heiti\fontsize{33pt}{41.25pt}\selectfont 毕业设计（论文）工作材料}\\[3.4em]
    \kaishu\zihao{3}%
    \begin{tblr}{
        colspec={
          Q[b,c,wd=5.5cm]
          Q[b,c,wd=2.3cm]
          Q[b,c,wd=1.8cm]
          Q[b,c,wd=3.5cm]
        },
        colsep=6pt,
        row{1-Z}={ht=0.68cm, abovesep=3.8pt, belowsep=0pt},
        hspan=minimal,
        vspan=minimal
      }
      \kaishuBF 学生姓名： & \YourName & \kaishuBF 学\hspace{0.5em}号： & \YourNumber \\
      \cline{2-2}\cline{4-4}
      \kaishuBF 学\hspace{2em}院： & \SetCell[c=3]{b,c}\YourCollege && \\
      \cline{2-4}
      \kaishuBF 专\hspace{2em}业： & \SetCell[c=3]{b,c}\YourMajor && \\
      \cline{2-4}
      \kaishuBF 设计（论文）题目： & \SetCell[c=3]{b,c}\PaperTitleLa && \\
      \cline{2-4}
      & \SetCell[c=3]{b,c}\PaperTitleLb && \\
      \cline{2-4}
      \kaishuBF 校内指导教师： & \SetCell[c=3]{b,c}\hau@coverfield{\SupervisorSignatureInA}{\SupervisorSignatureInB}{\SupervisorNameIn} && \\
      \cline{2-4}
      \kaishuBF 校外指导教师： & \SetCell[c=3]{b,c}\hau@coverfield{\SupervisorSignatureOutA}{\SupervisorSignatureOutB}{\SupervisorNameOut} && \\
      \cline{2-4}
    \end{tblr}

    \par\vspace{1.55em}
    {\heiti\fontsize{18pt}{22.5pt}\selectfont 材 \ 料 \ 目 \ 录}\par\vspace{0.4em}
    \songti\fontsize{14pt}{18.5pt}\selectfont
    \begin{tblr}{
        stretch=0,
        hlines={0.4pt}, hline{1,Z}={1pt},
        vlines={0.4pt}, vline{1,Z}={1pt},
        colspec={
          Q[c,m,wd=1.1cm]
          Q[c,m,wd=2.4cm]
          Q[l,m,wd=5.8cm]
          Q[c,m,wd=1.2cm]
          Q[c,m,wd=2.6cm]
        },
        colsep=3pt,
        row{1}={ht=0.65cm, abovesep=0pt, belowsep=0pt, font=\songti\fontsize{14pt}{18.5pt}\selectfont},
        row{2-Z}={ht=0.65cm, abovesep=0pt, belowsep=0pt, font=\kaishu\fontsize{14pt}{12pt}\selectfont},
        hspan=minimal,
        vspan=minimal
      }
      {\songtiBF 序号} & \SetCell[c=2]{c,m}{\songtiBF 名\hspace{3em}称} && {\songtiBF 数量} & {\songtiBF 备\hspace{1em}注} \\
      \SetCell[r=7]{c,m} 1 &
      \SetCell[r=7]{c,m} 毕业设计\newline（论文）\newline 前期工作\newline 材料 &
      前期工作材料封面 & 1 & \\
      & & 选题、审题表 & 1 & \\
      & & 任务书 & 1 & \\
      & & 开题报告〔含文献综述〕 & 1 & \\
      & & 开题答辩记录表 & 1 & \\
      & & 外文资料翻译〔含原文〕 & 1 & \\
      & & 中期检查表 & 1 & \\
      \SetCell[r=6]{c,m} 2 &
      \SetCell[r=6]{c,m} 毕业设计\newline（论文）\newline 后期工作\newline 材料 &
      毕业设计（论文）封面 & 1 & \\
      & & 指导教师、评阅教师、\newline 答辩组评语 & 1 & \\
      & & 指导教师、评阅教师、\newline 答辩组评分表 & 1 & \\
       & & 毕业答辩记录表 & 1 & \\
      & & 毕业设计（论文） & 1 & \\
      & & 毕业设计（论文）查重报\newline 告单（简洁版） & 1 & \\
    \end{tblr}

    \par\vspace{1.1em}
    {\heiti\fontsize{16pt}{20pt}\selectfont
      \PaperYear\hspace{0.8em}年\hspace{0.8em}\PaperMonth\hspace{0.8em}月}
  \end{minipage}%
}
\endinput
%%
%% End of file `hauthesis-binding-cover.cls'.
