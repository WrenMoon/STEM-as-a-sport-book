\NeedsTeXFormat{LaTeX2e}

\ProvidesClass{stembook}[2025/04/03 Custom Book Class]


% ============================================================
% Base class
% ============================================================

% Allow 10pt, 11pt and 12pt options from the main document

\DeclareOption{10pt}{\PassOptionsToClass{10pt}{book}}
\DeclareOption{11pt}{\PassOptionsToClass{11pt}{book}}
\DeclareOption{12pt}{\PassOptionsToClass{12pt}{book}}

\DeclareOption{openany}{\PassOptionsToClass{openany}{book}}
\DeclareOption{openright}{\PassOptionsToClass{openright}{book}}

\ExecuteOptions{11pt,openany}

\ProcessOptions\relax

\LoadClass{book}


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
  headheight=10pt,
  headsep=4mm,
  footskip=8mm
}


% ============================================================
% Chapter Styling
% ============================================================

\RequirePackage{titlesec}

\titleformat{\chapter}[display]
  {\LARGE\bfseries\color{blue}}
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

% This puts the chapter number and title into \leftmark.

\renewcommand{\chaptermark}[1]{%
  \markboth{\thechapter.\ #1}{}%
}


% ------------------------------------------------------------
% Normal pages
% ------------------------------------------------------------

\fancypagestyle{fancy}{%

  \fancyhf{}

  % Chapter title in the header (force black so it does not
  % inherit the blue colour that is active when \chaptermark runs)
  \fancyhead[L]{%
    \color{black}\bfseries\nouppercase{\leftmark}%
  }

  % Centered page number
  \fancyfoot[C]{%
    \fontsize{10}{12}\selectfont\thepage
  }

  % Black horizontal rule below header
  \renewcommand{\headrulewidth}{0.4pt}
  \renewcommand{\headrule}{%
    {\color{black}\hrule\@height\headrulewidth\@width\headwidth}%
    \vskip-\headrulewidth
  }

  % No line above footer
  \renewcommand{\footrulewidth}{0pt}
}


% ------------------------------------------------------------
% Chapter-opening pages
% ------------------------------------------------------------

% The book class automatically uses the plain style
% on chapter-opening pages.

\fancypagestyle{plain}{%

  \fancyhf{}

  % Centered page number
  \fancyfoot[C]{%
    \fontsize{9}{11}\selectfont\thepage
  }

  % No header and no horizontal rule
  \renewcommand{\headrulewidth}{0pt}

  % No footer rule
  \renewcommand{\footrulewidth}{0pt}
}


% ------------------------------------------------------------
% Default page style
% ------------------------------------------------------------

\pagestyle{fancy}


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
