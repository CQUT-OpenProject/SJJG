\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sjjgexp}[2026/10/18 SJJG experiment report]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[a4paper]{article}
\RequirePackage{cqutreportfonts}
\cqutApplySchoolFonts

\RequirePackage[top=2.54cm,bottom=2.54cm,left=3.18cm,right=3.18cm]{geometry}
\RequirePackage{setspace}
\RequirePackage{indentfirst}
\RequirePackage{enumitem}
\RequirePackage{hyperref}

\hypersetup{hidelinks}
\pagestyle{plain}

\newcommand{\exptitle}[1]{%
  \vspace*{7.8pt}
  \begin{center}
    {\fontsize{18pt}{21.6pt}\selectfont #1\par}
  \end{center}
  \vspace{7.8pt}
}

\newcommand{\studentinfo}{%
  \noindent 姓名：\underline{\makebox[2.65cm][c]{}}\quad
  学号：\underline{\makebox[2.65cm][c]{}}\par
  \vspace{7.8pt}
}

\newcommand{\reportsection}[1]{%
  \vspace{7.8pt}
  {\noindent\fontsize{14pt}{16.8pt}\selectfont #1\par}
  \vspace{7.8pt}
}

\newcommand{\reportsectionbold}[1]{%
  \vspace{7.8pt}
  {\noindent\fontsize{14pt}{16.8pt}\selectfont\bfseries #1\par}
  \vspace{7.8pt}
}

\newcommand{\normalpara}[1]{%
  \noindent #1\par
}

\newcommand{\indentpara}[1]{%
  \noindent\hspace*{2em}#1\par
}

\newlist{reportitems}{enumerate}{1}
\setlist[reportitems]{%
  label=\arabic*),
  leftmargin=42pt,
  labelwidth=21pt,
  labelsep=0pt,
  itemindent=0pt,
  align=left,
  topsep=0pt,
  partopsep=0pt,
  parsep=0pt,
  itemsep=0pt
}

\let\cqut@savedBeginReportBody\cqutBeginReportBody
\renewcommand{\cqutBeginReportBody}{%
  \cqut@savedBeginReportBody
  \fontsize{10.5pt}{15.6pt}\selectfont
}

\endinput
