%%
%% This is file `hauthesis-proposal.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `proposal-cls')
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
\ProvidesClass{hauthesis-proposal}
[2027/01/01 2.0.1 Huai'an University Proposal Template]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

\RequirePackage{geometry}
\geometry{a4paper,top=2.54cm,bottom=2.54cm,left=2.5cm,right=2cm,bindingoffset=0.5cm,headsep=20pt}
\RequirePackage{amssymb}
\RequirePackage{tabularray}
\RequirePackage{array}
\RequirePackage{graphicx}
\RequirePackage{fancyhdr}
\RequirePackage{xcolor}
\RequirePackage{enumitem}
\RequirePackage{eso-pic}
\RequirePackage{tikz}
\usetikzlibrary{calc}
\setmainfont{Times New Roman}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[C]{\songtiBF\zihao{2}\ziju{0.5}毕业设计（论文）开题报告}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0mm}
\fancyfoot[C]{\thepage}
\setcounter{page}{0}

%% 定义大边框（注释保留）
\AddToShipoutPictureBG{
  \ifnum\value{page}>0
    \begin{tikzpicture}[overlay,remember picture]
        \draw[line width=1.01pt,black]
        ($(current page.south west) + (2.5cm,2.24cm)$) rectangle
        ($(current page.north east) + (-1.5cm,-2.24cm)$);
    \end{tikzpicture}
  \fi
}

\newcommand{\myhrule}[4]{%
  \par\vspace{#1}%
  \noindent\hspace*{#2}%
  \rule{\dimexpr\textwidth+#3}{0.5pt}%
  \par\vspace{#4}%
}

\newCJKfontfamily{\songtiBF}{SimSun}[FakeBold=2.0]
\newCJKfontfamily{\kaishuBF}{KaiTi}[FakeBold=2.0]
\newCJKfontfamily{\heitiBF}{SimHei}[FakeBold=2.0]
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

\newcounter{hau@litsec}
\newcounter{hau@ref}
\newcounter{hau@researchsec}
\newif\ifhau@litrefs

\newcommand{\hau@subheading}[1]{%
  \par\vspace{3pt}%
  {\noindent\linespread{1}\songtiBF\fontsize{12bp}{23.4bp}\selectfont #1\par}%
  \vspace{3pt}%
}

\newcommand{\LiteratureSubsection}[1]{%
  \ifhau@litrefs
    \ClassError{hauthesis-proposal}{参考文献必须是第一部分的最后一节}{请将参考文献放在所有小节之后，不要在其后继续使用 \string\LiteratureSubsection。}%
  \fi
  \stepcounter{hau@litsec}%
  \hau@subheading{1.\thehau@litsec\hspace{0.5em}#1}%
}

\newcommand{\LiteratureReferences}{%
  \ifhau@litrefs
    \ClassError{hauthesis-proposal}{参考文献章节只能出现一次}{请勿重复使用 \string\LiteratureReferences。}%
  \fi
  \stepcounter{hau@litsec}%
  \hau@subheading{1.\thehau@litsec\hspace{0.5em}参考文献}%
  \setcounter{hau@ref}{0}%
  \hau@litrefstrue
}

\newcommand{\ReferenceItem}[1]{%
  \ifhau@litrefs\else
    \ClassError{hauthesis-proposal}{参考文献条目必须位于参考文献标题之后}{请先使用 \string\LiteratureReferences。}%
  \fi
  \par\noindent\hangindent=2em\hangafter=1
  \stepcounter{hau@ref}%
  \makebox[2em][l]{[\thehau@ref]}\hbox{}#1\par
}

\newcommand{\ResearchSubsection}[1]{%
  \stepcounter{hau@researchsec}%
  \hau@subheading{2.\thehau@researchsec\hspace{0.5em}#1}%
}

\newcommand{\OpenRep}{
  \vspace*{\baselineskip}
  %\vspace*{10pt}
  \thispagestyle{empty}
  \begin{center}
    {\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}\\[3em]
    {\heiti\fontsize{38pt}{47.5pt}\selectfont 毕业设计（论文）开题报告}\\[7.5em]
    \kaishu\zihao{3}
    \begin{tblr}{
        colspec = {
          Q[b,j,wd=2.9cm]
          Q[b,c,wd=3.2cm]
          Q[b,c,wd=2.2cm]
          Q[b,c,wd=4.0cm]
        },
        colsep=6pt,
        row{1-Z} = {ht=1.05cm, abovesep=10pt, belowsep=0pt},
        hspan = minimal,
        vspan = minimal,
      }

      % 姓名、学号
      \kaishuBF 学 \ 生 \ 姓 \ 名： & \YourName &
      \kaishuBF 学\hspace{1em}号： & \YourNumber \\
      \cline{2-2}\cline{4-4}

      % 学院
      \kaishuBF 学\hspace{2.7em}院： & \SetCell[c=3]{b,c}\YourCollege & & \\
      \cline{2-4}

      % 专业
      \kaishuBF 专\hspace{2.7em}业： & \SetCell[c=3]{b,c}\YourMajor & & \\
      \cline{2-4}

      % 论文题目（两行）
      \kaishuBF\scalebox{0.6}[1]{设计（论文）题目}： & \SetCell[c=3]{b,c}\PaperTitleLa & & \\
      \cline{2-4}
      \rule{0pt}{20pt} & \SetCell[c=3]{b,c}\PaperTitleLb & & \\
      \cline{2-4}

      % 指导老师
      \kaishuBF\scalebox{0.8}[1]{校内指导老师}： & \SetCell[c=3]{b,c}\hau@coverfield{\SupervisorSignatureInA}{\SupervisorSignatureInB}{\SupervisorNameIn} & & \\
      \cline{2-4}
      \kaishuBF\scalebox{0.8}[1]{校外指导老师}： & \SetCell[c=3]{b,c}\hau@coverfield{\SupervisorSignatureOutA}{\SupervisorSignatureOutB}{\SupervisorNameOut} & & \\
      \cline{2-4}

    \end{tblr}

    % 开题日期
    \par\vspace{8em}
    \heiti\fontsize{16pt}{20pt}\selectfont
    \OpenYear\hspace{1em}年\hspace{1em}\OpenMonth\hspace{1em}月\hspace{1em}\OpenDay\hspace{1em}日
  \end{center}

  % 文献综述
  \newpage
  \newgeometry{a4paper,top=2.54cm,bottom=2.54cm,left=2.5cm,right=2cm,bindingoffset=0.5cm,headsep=10mm}
  \zihao{4}
  \vspace{-\baselineskip}
  \begin{itemize}[leftmargin=0.7cm, labelsep=0pt, nosep]
    \item[1．]结合毕业设计（论文）课题情况，根据所查阅的文献资料，
              每人撰写2000字左右的文献综述。
  \end{itemize}
  \myhrule{-4mm}{-5mm}{10mm}{-3pt}
  \par
  \begingroup
    \setcounter{hau@litsec}{0}%
    \setcounter{hau@ref}{0}%
    \hau@litrefsfalse
    \linespread{1}\songti\fontsize{12bp}{23.4bp}\selectfont
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0pt}%
    \LiteratureSummary
  \par
  \endgroup

  % 研究手段
  \myhrule{-4mm}{-5mm}{10mm}{-3pt}
  \zihao{4}
  \begin{itemize}[leftmargin=0.7cm, labelsep=0pt, nosep]
    \item[2．]本课题要研究或解决的问题和拟采用的研究手段（途径）
  \end{itemize}
  \myhrule{-4mm}{-5mm}{10mm}{-3pt}
  \par
  \begingroup
    \setcounter{hau@researchsec}{0}%
    \linespread{1}\songti\fontsize{12bp}{23.4bp}\selectfont
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0pt}%
    \ResearchTool
  \par
  \endgroup

  % 指导教师意见
  \newpage
  \noindent
  \songtiBF
  \fontsize{14pt}{21pt}\selectfont 指导教师意见：
  \myhrule{-6mm}{-5mm}{10mm}{-6pt}
  \hau@subheading{对“文献综述”的评语：}
  \begingroup
    \linespread{1}\songti\fontsize{12bp}{23.4bp}\selectfont
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0pt}%
    \LiteratureSummaryReview
  \par
  \endgroup

  % 指导教师意见：对结果的预测
  \myhrule{-4mm}{-5mm}{10mm}{-6pt}
  \hau@subheading{对本课题深度、广度及工作量的意见和对设计（论文）结果的预测：}
  \begingroup
    \linespread{1}\songti\fontsize{12bp}{23.4bp}\selectfont
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0pt}%
    \ResearchResultPrediction
  \par
  \endgroup

  % 指导教师签名、日期（写开题答辩日期前2天）
  \par\vspace{2mm}\hspace*{15em}
  \songti\fontsize{14pt}{21pt}\selectfont
  指导教师（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\TeacherSignatureA}{\TeacherSignatureB}}}$
  \par\vspace{-1mm}\hspace*{21em}
  \YearA~年\MonthA~月\DayA~日

  % 专业审查意见
  \myhrule{-4mm}{-5mm}{10mm}{-3pt}
  \noindent\songti\fontsize{14pt}{21pt}\selectfont
  所在专业审查意见：
  \par
  \begingroup
    \linespread{1}\songti\fontsize{12bp}{23.4bp}\selectfont
    \setlength{\parindent}{2em}%
    \setlength{\parskip}{0pt}%
    \MajorReviewOpinion
  \par
  \endgroup

  % 专业负责人签名、日期（写开题答辩日期）
  \par\vspace{2mm}\hspace*{11.5em}
  \songti\fontsize{14pt}{21pt}\selectfont
  专业负责人（签名）：$\underline{\makebox[8em][c]{\hau@signatureline{\MajorSignatureA}{\MajorSignatureB}}}$
  \par\vspace{-2mm}\hspace*{21em}
  \YearB~年\MonthB~月\DayB~日
}
\clearpage
\endinput
%%
%% End of file `hauthesis-proposal.cls'.
