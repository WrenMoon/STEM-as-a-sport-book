\NeedsTeXFormat{LaTeX2e}

\ProvidesClass{stembook}[2025/04/03 Custom Book Class]


% ============================================================
% Base class
% ============================================================

\DeclareOption{10pt}{\PassOptionsToClass{10pt}{book}}
\DeclareOption{11pt}{\PassOptionsToClass{11pt}{book}}
\DeclareOption{12pt}{\PassOptionsToClass{12pt}{book}}

\DeclareOption{openany}{\PassOptionsToClass{openany}{book}}
\DeclareOption{openright}{\PassOptionsToClass{openright}{book}}

\ExecuteOptions{11pt,openany}

\ProcessOptions\relax

\LoadClass{book}


% ============================================================
% Colors (loaded early so every later package can use them)
% ============================================================

\RequirePackage{xcolor}


% ============================================================
% Page Layout
% ============================================================

\RequirePackage{geometry}

\geometry{
  paperwidth=140mm,
  paperheight=210mm,
  top=9mm,
  bottom=9mm,
  left=9mm,
  right=9mm,
  includehead,
  includefoot,
  headheight=0mm,
  headsep=10mm,
  footskip=8mm
}


% ============================================================
% Chapter Styling
% ============================================================

\RequirePackage{titlesec}

\titleformat{\chapter}[display]
  {\Large\bfseries\color{blue}}
  {\chaptername\ \thechapter}
  {20pt}
  {\LARGE}
  [\vspace{0.6ex}{\color{red}\titlerule[2pt]}]

\titlespacing*{\chapter}{0pt}{-10pt}{25pt}


% ============================================================
% Section Formatting
% ============================================================

\titleformat{\section}[block]
  {\Large\color{blue}}
  {\thesection}
  {1em}
  {}
  [\vspace{-2ex}{\color{green}\rule{0.8\textwidth}{1.5pt}}]

\titlespacing*{\section}{0pt}{12pt}{6pt}


% ============================================================
% Subsection Formatting
% ============================================================

\newcommand{\subsectioncolorbox}[1]{%
  \colorbox{red!15}{\strut#1}%
}

\titleformat{\subsection}
  {\large\bfseries}
  {\thesubsection}
  {1em}
  {\subsectioncolorbox}


% ============================================================
% Font and Typography
% ============================================================

\RequirePackage{newpxtext,newpxmath}

\RequirePackage[T1]{fontenc}

\RequirePackage{microtype}


% ============================================================
% Headers and Footers
% ============================================================

\RequirePackage{fancyhdr}


% ------------------------------------------------------------
% Chapter mark
% ------------------------------------------------------------

% \textcolor{black}{...} creates a self-contained colour group
% that overrides the blue scope from \titleformat{\chapter}.

\renewcommand{\chaptermark}[1]{%
  \markboth{\protect\textcolor{black}{#1}}{}%
}


% ------------------------------------------------------------
% Normal pages
% ------------------------------------------------------------

\fancypagestyle{fancy}{%

  \fancyhf{}

  \fancyhead[L]{%
    \textcolor{black}{\bfseries\nouppercase{\leftmark}}%
  }

  \fancyfoot[C]{%
    \fontsize{10}{12}\selectfont\thepage
  }

  \renewcommand{\headrulewidth}{0.4pt}

  \renewcommand{\footrulewidth}{0pt}
}


% ------------------------------------------------------------
% Chapter-opening pages
% ------------------------------------------------------------

\fancypagestyle{plain}{%

  \fancyhf{}

  \fancyfoot[C]{%
    \fontsize{9}{11}\selectfont\thepage
  }

  \renewcommand{\headrulewidth}{0pt}

  \renewcommand{\footrulewidth}{0pt}
}


% ------------------------------------------------------------
% Default page style
% ------------------------------------------------------------

\pagestyle{fancy}

% Force the header rule to be black globally so it cannot
% inherit green or blue from section / chapter colour scopes.
\renewcommand{\headrule}{%
  \vbox to 0pt{%
    \textcolor{black}{%
      \hrule\@height\headrulewidth\@width\headwidth
    }%
    \vss
  }%
}


% ============================================================
% Hyperlinks and Colors
% ============================================================

\RequirePackage[
  colorlinks=true,
  linkcolor=blue,
  citecolor=blue,
  urlcolor=blue
]{hyperref}


% ============================================================
% Lists Formatting
% ============================================================

\RequirePackage{enumitem}

\setlist[itemize]{
  left=0pt,
  label=\textbullet
}


% ============================================================
% Line Spacing
% ============================================================

\RequirePackage{setspace}

\onehalfspacing


% ============================================================
% Custom Quotes
% ============================================================

\RequirePackage{quoting}

\quotingsetup{
  vskip=10pt,
  leftmargin=20pt,
  rightmargin=20pt
}


% ============================================================
% End of Class
% ============================================================

\endinput
