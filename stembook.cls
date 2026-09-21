\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{mybook}[2025/04/03 Custom Book Class]



% Base class
\LoadClass[11pt,openany]{book}

% Page Layout
\RequirePackage[a4paper,top=1in,bottom=1in,left=1.2in,right=1.2in]{geometry}
% \geometry{paperwidth=8.27in, paperheight=11.69in, top=2.145 in, bottom=2.145in, left=2.035in, right=1.635in}

\geometry{paperwidth=140mm, paperheight=210mm, top=9mm, bottom=19mm, left=9mm, right=9mm}

% Font and Typography



%\usepackage[
 % paperwidth=6in,
%  paperheight=9in,
%  top=1in,
%  bottom=1in,
%  left=1in,
%  right=1in
%]{geometry}

% Chapter Styling
\RequirePackage{titlesec}
\titleformat{\chapter}[display]
  {\LARGE\bfseries\color{blue}}
  {\chaptername\ \thechapter}{20pt}{\LARGE}
  [\vspace{0.6ex}{\color{red}\titlerule[2pt]}] % 2pt thick red line
\titlespacing*{\chapter}{0pt}{-10pt}{25pt}

% Section and Subsection Formatting

\titleformat{\section}[block]
  {\Large\color{blue}} % <-- no bold here
  {\thesection}{1em}{}
  [\vspace{-2ex}{\color{green}\rule{0.8\textwidth}{1.5pt}}]
  \titlespacing*{\section}{0pt}{12pt}{6pt}

\titleformat{\subsection}
  {\large\bfseries}{\thesubsection}{1em}{}

\newcommand{\subsectioncolorbox}[1]{\colorbox{red!15}{\strut#1}}

% Use the wrapper macro in \titleformat
\titleformat{\subsection}
  {\large\bfseries} % Font size and style
  {\thesubsection} % Subsection number
  {1em} % Spacing between number and title
  {\subsectioncolorbox} % Use the wrapper macro
  
\usepackage{newpxtext,newpxmath} % Palatino
%\usepackage{ebgaramond}        % Garamond
 %\usepackage{newtxtext,newtxmath} % Times
\RequirePackage[T1]{fontenc}
\RequirePackage{microtype}

% Headers & Footers
\RequirePackage{fancyhdr}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\bfseries\leftmark}
\fancyfoot[C]{\fontsize{10}{12}\selectfont\thepage}
\setlength{\footskip}{10mm}
%\setlength{\headheight}{4mm}
%\setlength{\headsep}{3mm}

% Define the plain page style as well
\fancypagestyle{plain}{
    \fancyhf{}
    \fancyfoot[C]{\fontsize{9}{11}\selectfont\thepage}
}
\setlength{\headheight}{2mm}
%\setlength{\headsep}{3mm}
%\setlength{\footskip}{10mm}

% Hyperlinks & Colors
\RequirePackage[colorlinks=true, linkcolor=blue, citecolor=blue, urlcolor=blue]{hyperref}

% Lists Formatting
\RequirePackage{enumitem}
\setlist[itemize]{left=0pt,label=\textbullet}

% Line Spacing
\RequirePackage{setspace}
\onehalfspacing

% Custom Quotes
\RequirePackage{quoting}
\quotingsetup{vskip=10pt, leftmargin=20pt, rightmargin=20pt}

% Chapter Page Style
\renewcommand{\chaptermark}[1]{\markboth{\thechapter. #1}{}}

% Begin Document
\endinput

