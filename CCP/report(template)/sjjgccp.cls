\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sjjgccp}[2026/10/18 SJJG course-design report]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[11pt,a4paper]{article}
\RequirePackage{cqutreportfonts}
\cqutApplySchoolFonts

\RequirePackage[top=2.54cm,bottom=2.54cm,left=3.18cm,right=3.18cm]{geometry}
\RequirePackage{array}
\RequirePackage{multirow}
\RequirePackage{tabularx}
\RequirePackage[normalem]{ulem}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{titlesec}
\RequirePackage{fancyhdr}
\RequirePackage{hyperref}

\hypersetup{hidelinks}
\pagestyle{plain}

\newlength{\coverformwidth}
\setlength{\coverformwidth}{10.8cm}
\newlength{\coverlabelwidth}
\newlength{\coverlabelcolwidth}

\newcommand{\coverblank}[2]{%
  \makebox[\textwidth][c]{%
    {\fontsize{16pt}{24pt}\selectfont
    \settowidth{\coverlabelwidth}{#1}%
    #1\underline{\makebox[\dimexpr\coverformwidth-\coverlabelwidth\relax][c]{#2}}}%
  }\par\vspace{0.42cm}%
}
\newcommand{\shortcoverblank}[3]{%
  \makebox[\textwidth][c]{%
    {\fontsize{16pt}{24pt}\selectfont
    \settowidth{\coverlabelcolwidth}{院系名称}%
    \makebox[\coverlabelcolwidth][l]{#1\hfill #2}%
    \underline{\makebox[\dimexpr\coverformwidth-\coverlabelcolwidth\relax][c]{#3}}}%
  }\par\vspace{0.42cm}%
}
\newcommand{\coverblankwide}[2]{%
  \makebox[\textwidth][c]{%
    {\fontsize{20pt}{28pt}\selectfont\bfseries
    \settowidth{\coverlabelwidth}{#1}%
    #1\underline{\makebox[\dimexpr\coverformwidth-\coverlabelwidth\relax][c]{#2}}}%
  }\par\vspace{0.5cm}%
}

\newcommand{\studentidrow}{%
  \makebox[\textwidth][c]{%
    \makebox[\coverformwidth][l]{%
      {\fontsize{16pt}{24pt}\selectfont
      \settowidth{\coverlabelwidth}{学生姓名}%
      \settowidth{\coverlabelcolwidth}{学号}%
      学生姓名\underline{\makebox[\dimexpr\coverformwidth-\coverlabelwidth-\coverlabelcolwidth-3.15cm\relax][c]{}}%
      学号\underline{\makebox[3.15cm][c]{}}}%
    }%
  }\par\vspace{0.42cm}%
}
\newcommand{\reporttitle}[1]{%
  \begin{center}
    {\fontsize{16pt}{22pt}\selectfont #1}
  \end{center}
}
\newcommand{\reportsection}[1]{%
  \vspace{0.35\baselineskip}
  {\noindent\fontsize{12pt}{18pt}\selectfont\bfseries #1\par}
  \vspace{0.2\baselineskip}
}
\newcommand{\labelpara}[1]{\noindent\textbf{#1}\par}
\newcommand{\codeText}[1]{{\ttfamily #1}}
\newcommand{\codeLine}[1]{\noindent\hspace*{2em}{\fontsize{9pt}{13pt}\selectfont\ttfamily #1}\par}
\newcommand{\plainCode}[1]{\noindent{\fontsize{9pt}{13pt}\selectfont\ttfamily #1}\par}
\newcommand{\tabcode}[1]{\noindent\hspace*{2em}#1\par}
\newcommand{\tabtabcode}[1]{\noindent\hspace*{4em}#1\par}

\newcommand{\makecover}{%
  \begin{titlepage}
    \thispagestyle{empty}
    \centering
    \vspace*{1.0cm}
    \makebox[\textwidth][c]{%
      \cqutCoverLogoHorizontal[10.9cm]%
    }\par
    \vspace{2.4cm}
    {\fontsize{36pt}{48pt}\selectfont 课\quad 程\quad 设\quad 计\par}
    \vspace{1.55cm}
    \coverblankwide{课程名}{程序设计实践III}
    \vspace{1.65cm}
    \coverblank{院系名称}{计算机科学与工程学院}
    \shortcoverblank{班}{级}{}
    \studentidrow
    \coverblank{指导教师}{}
    \coverblank{评阅教师}{}
    \shortcoverblank{时}{间}{}
    \vfill
  \end{titlepage}%
}

% Word 课程设计：五号、约 1.5 倍行距
\let\cqut@savedBeginReportBody\cqutBeginReportBody
\renewcommand{\cqutBeginReportBody}{%
  \cqut@savedBeginReportBody
  \fontsize{10.5pt}{15.6pt}\selectfont
}

\endinput
