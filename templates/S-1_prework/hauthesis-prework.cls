%%
%% This is file `hauthesis-prework.cls',
%% generated with the docstrip utility.
%%
%% The original source files were:
%%
%% hauthesis.dtx  (with options: `prework-cls')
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
\ProvidesClass{hauthesis-prework}
[2027/01/01 2.0.1 Huai'an University Pre-work Materials Template]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexart}}
\ProcessOptions\relax
\LoadClass[a4paper]{ctexart}

\RequirePackage{geometry}
\geometry{a4paper,top=2cm,bottom=2cm,left=2.54cm,right=2.2cm,bindingoffset=0.4cm}
\RequirePackage{array}
\RequirePackage{amssymb}
\RequirePackage{tabularray}
\RequirePackage{graphicx}
\setmainfont{Times New Roman}

\newCJKfontfamily{\songtiBF}{SimSun}[FakeBold=2.0]
\newCJKfontfamily{\kaishuBF}{KaiTi}[FakeBold=2.0]
\newCJKfontfamily{\heitiBF}{SimHei}[FakeBold=2.0]

\newcommand{\hau@signature}[1]{%
\includegraphics[height=0.025\textwidth]{#1}%
}
\newcommand{\hau@signatureline}[2]{%
\ifdefined#1
\ifx#1\@empty\else
\hau@signature{#1}%
\fi
\fi
\ifdefined#2
\ifx#2\@empty\else
\hspace{6pt}\hau@signature{#2}%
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

\newcommand{\PreWorkMaterials}{%
\thispagestyle{empty}%
\begin{center}
{\kaishu\fontsize{26pt}{32.5pt}\selectfont 淮 \ 安 \ 大 \ 学}\\[2.5em]
{\heiti\fontsize{33pt}{41.25pt}\selectfont 毕业设计（论文）前期工作材料}\\[4em]
\kaishu\zihao{3}

\begin{tabular}{
>{\centering\arraybackslash}m{2.5cm}%
>{\centering\arraybackslash}m{3.6cm}%
>{\centering\arraybackslash}m{2.2cm}%
>{\centering\arraybackslash}m{4.0cm}}
\kaishuBF 学生姓名： & \YourName &
\kaishuBF 学\:\quad\:号： & \YourNumber \\
\cline{2-2}\cline{4-4}
\end{tabular}

\par\vspace{4mm}
\begin{tabular}{
>{\centering\arraybackslash}m{2.5cm}%
>{\centering\arraybackslash}m{10.65cm}}
\kaishuBF 学\hspace{2em}院： & \YourCollege \\
\cline{2-2}
\end{tabular}

\par\vspace{4mm}
\begin{tabular}{
>{\centering\arraybackslash}m{2.5cm}%
>{\centering\arraybackslash}m{10.65cm}}
\kaishuBF 专\hspace{2em}业： & \YourMajor \\
\cline{2-2}
\end{tabular}

\par\vspace{4mm}
\begin{tabular}{
>{\centering\arraybackslash}b{4.5cm}%
>{\centering\arraybackslash}b{8.65cm}}
\kaishuBF 设计（论文）题目： & \PaperTitleLa \\
\cline{2-2}
\rule{0pt}{26pt} & \PaperTitleLb \\
\cline{2-2}
\end{tabular}

\par\vspace{6mm}
\begin{tabular}{
>{\centering\arraybackslash}m{3.6cm}%
>{\centering\arraybackslash}m{2.6cm}%
>{\centering\arraybackslash}m{3.6cm}%
>{\centering\arraybackslash}m{2.5cm}}
\kaishuBF 校内指导老师： & \hau@coverfield{\SupervisorSignatureInA}{\SupervisorSignatureInB}{\SupervisorNameIn} &
\kaishuBF 专业技术职务： & \SupervisorTitleIn \\
\cline{2-2}\cline{4-4}
\end{tabular}

\par\vspace{4mm}
\begin{tabular}{
>{\centering\arraybackslash}m{3.6cm}%
>{\centering\arraybackslash}m{2.6cm}%
>{\centering\arraybackslash}m{3.6cm}%
>{\centering\arraybackslash}m{2.5cm}}
\kaishuBF 校外指导老师： & \hau@coverfield{\SupervisorSignatureOutA}{\SupervisorSignatureOutB}{\SupervisorNameOut} &
\kaishuBF 专业技术职务： & \SupervisorTitleOut \\
\cline{2-2}\cline{4-4}
\end{tabular}
\end{center}

\par\vspace{1.75em}
\begin{center}
{\heiti\fontsize{18pt}{22.5pt}\selectfont 材 \ 料 \ 目 \ 录}\\[1em]
\begin{tblr}{
hlines   = {0.4pt}, hline{1,Z} = {1pt},
vlines   = {0.4pt}, vline{1,Z} = {1pt},
colspec  = {Q[c,wd=1cm] Q[l,wd=7.8cm] Q[c,wd=1cm] Q[c,wd=2cm]},
row{1}   = {ht=1cm, font=\songtiBF\fontsize{14pt}{17.5pt}},
row{2-Z} = {ht=0.68cm,font=\kaishu\fontsize{16pt}{18pt}},
}
{\songtiBF\fontsize{14pt}{17.5pt}序号} & \SetCell{c}
{\songtiBF\fontsize{14pt}{17.5pt}名\hspace{2.5em}称} &
{\songtiBF\fontsize{14pt}{17.5pt}数量} &
{\songtiBF\fontsize{14pt}{17.5pt}备\hspace{1.2em}注} \\
1 & 选题、审题表            & \QuantityA & \RemarkA \\
2 & 任务书                  & \QuantityB & \RemarkB \\
3 & 开题报告〔含文献综述〕  & \QuantityC & \RemarkC \\
4 & 开题答辩记录表          & \QuantityD & \RemarkD \\
5 & 外文资料翻译〔含原文〕  & \QuantityE & \RemarkE \\
6 & 中期检查表              & \QuantityF & \RemarkF \\
\end{tblr}

\par\vspace{2.5em}
\heiti\fontsize{16pt}{20pt}\selectfont
\PreWorkYear\hspace{1em}年\hspace{1em}\PreWorkMonth\hspace{1em}月
\end{center}
}
\endinput
%%
%% End of file `hauthesis-prework.cls'.
