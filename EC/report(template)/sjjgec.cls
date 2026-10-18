\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sjjgec}[2026/10/18 SJJG experiment-case report]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[12pt,a4paper]{article}
\RequirePackage{cqutreportfonts}
\cqutApplySchoolFonts

\RequirePackage[top=2.45cm,bottom=2.15cm,left=2.65cm,right=2.65cm,headheight=18pt,headsep=0.55cm]{geometry}
\RequirePackage{array}
\RequirePackage{xcolor}
\RequirePackage{fancyhdr}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{hyperref}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{multirow}
\RequirePackage{diagbox}
\RequirePackage{booktabs}
\RequirePackage{tikz}
\RequirePackage{tocloft}

\hypersetup{hidelinks}

\definecolor{lightgray}{RGB}{218,218,218}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\fontsize{10.5pt}{13pt}\selectfont 重庆理工大学}
\fancyhead[R]{\fontsize{10.5pt}{13pt}\selectfont 《数据结构》实验案例}
\renewcommand{\headrulewidth}{0.55pt}
\fancyfoot[C]{\fontsize{10.5pt}{13pt}\selectfont\thepage}

\setcounter{tocdepth}{2}
\renewcommand{\contentsname}{目录}
\renewcommand{\cftsecleader}{\cftdotfill{\cftdotsep}}
\renewcommand{\cftsubsecleader}{\cftdotfill{\cftdotsep}}
\setlength{\cftsecindent}{0pt}
\setlength{\cftsubsecindent}{1.35cm}
\setlength{\cftsecnumwidth}{0pt}
\setlength{\cftsubsecnumwidth}{0pt}
\setlength{\cftbeforesecskip}{0.1cm}
\setlength{\cftbeforesubsecskip}{-0.1cm}
\renewcommand{\cftsecfont}{\fontsize{10.5pt}{12pt}\selectfont\bfseries}
\renewcommand{\cftsecpagefont}{\fontsize{10.5pt}{12pt}\selectfont\bfseries}
\renewcommand{\cftsubsecfont}{\fontsize{9.5pt}{10pt}\selectfont}
\renewcommand{\cftsubsecpagefont}{\fontsize{9.5pt}{10pt}\selectfont}

\newcommand{\blankline}{\rule{2.45cm}{0.4pt}}
\newcommand{\expchapter}[1]{%
  \phantomsection\addcontentsline{toc}{section}{#1}%
  \begin{center}{\fontsize{16pt}{24pt}\selectfont\bfseries #1}\end{center}}
\newcommand{\sect}[1]{%
  \phantomsection\addcontentsline{toc}{subsection}{【#1】}%
  \vspace{0.15cm}\noindent{\bfseries【#1】}\par}
\newcommand{\figcaption}[1]{%
  \begin{center}{\fontsize{9.5pt}{12pt}\selectfont #1}\end{center}}
\newcommand{\makerealtoc}{%
  \thispagestyle{fancy}%
  \vspace*{-0.9cm}%
  \begin{center}
    {\fontsize{18pt}{28pt}\selectfont\bfseries 目录}
  \end{center}
  \vspace{0.15cm}
  \@starttoc{toc}
}

\newcommand{\makecover}{%
  \begin{titlepage}
    \thispagestyle{fancy}
    \centering
    \vspace*{3.05cm}
    {\fontsize{46pt}{58pt}\selectfont\bfseries 数据结构\par}
    \vspace{3.15cm}
    {\fontsize{34pt}{46pt}\selectfont\bfseries 实验案例\par}
    \vspace{3.45cm}
    {\fontsize{18pt}{28pt}\selectfont\bfseries 主讲老师：卢玲\par}
    \vfill
    {\fontsize{18pt}{28pt}\selectfont\bfseries 计算机科学与技术专业\par}
    \vspace{0.25cm}
    {\fontsize{18pt}{28pt}\selectfont\bfseries 二〇二二年四月\par}
    \vspace{1.9cm}
  \end{titlepage}%
  \setcounter{page}{2}%
  \clearpage
  \makerealtoc
  \clearpage
}

% Word 实验案例：五号
\let\cqut@savedBeginReportBody\cqutBeginReportBody
\renewcommand{\cqutBeginReportBody}{%
  \cqut@savedBeginReportBody
  \fontsize{10.5pt}{15.8pt}\selectfont
}

\endinput
