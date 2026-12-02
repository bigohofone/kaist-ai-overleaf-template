% KAIST AI technical report class for arXiv (pdfLaTeX).
%
% Derived from the UC Berkeley RAIL tech report template, itself an edited
% version of the Google DeepMind tech report template (obtained from tex
% sources of Google DeepMind arXiv papers).
%
% Licence: Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kaist-ai}
\RequirePackage{fix-cm} % Scalable Computer Modern math fonts (avoids size substitution warnings)
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions
\LoadClass{article}

% Theme-only packages. Content packages live in paper.tex so they can be
% copied to conference templates, which load their own fonts, layout and natbib.
\RequirePackage[T1]{fontenc}                    % 8-bit font encoding (hyphenation, copy-paste)
\RequirePackage[english]{babel}                 % English hyphenation rules
\RequirePackage{XCharter}                       % Main text font (Charter)
\RequirePackage[scaled=1.1]{zlmtt}              % Typewriter font sized to match Charter
\RequirePackage[tracking=smallcaps,patch=none]{microtype} % Finer spacing and justification
\RequirePackage[table]{xcolor}                  % Theme colors (same options as paper.tex to avoid a clash)
\RequirePackage{graphicx}                       % Logo in the header
\RequirePackage[left=2.2cm, right=2.2cm, top=3cm, bottom=3cm,
  headheight=40pt, headsep=20pt, a4paper]{geometry} % Page size and margins
\RequirePackage{enumitem}                       % List spacing
\RequirePackage{fancyhdr}                       % Headers and footers
\RequirePackage[explicit]{titlesec}             % Section heading styles
\RequirePackage{caption}                        % Caption styling
\RequirePackage{authblk}                        % Authors and affiliations
\RequirePackage[authoryear, round]{natbib}      % Author-year citations (\citet, \citep)

\definecolor{kaistblue}{HTML}{004191}
% hyperref is loaded in paper.tex; fall back to plain text if it is removed.
\PassOptionsToPackage{colorlinks=true, allcolors=kaistblue}{hyperref}
\AtBeginDocument{\providecommand{\href}[2]{#2}}

\setlength{\parindent}{0pt}
\setlength{\parskip}{5.5pt}
\setlist[itemize]{noitemsep}
\setlist[enumerate]{noitemsep}

\newcommand{\email}[1]{\href{mailto:#1}{\texttt{#1}}}
\newtoks\correspondingauthor
\newtoks\paperurl
\newtoks\reportnumber

%% Authors
\setcounter{Maxaffil}{0}
\setlength{\affilsep}{0.2em}
\renewcommand\Authfont{\normalfont\bfseries\fontsize{10}{13}\selectfont}
\renewcommand\Affilfont{\normalfont\fontsize{9}{13}\selectfont}
\renewcommand\AB@affilsepx{, \protect\Affilfont}
\renewcommand\Authands{ and }

%% Header and footer
\newcommand{\footerfont}{\color{black}\normalfont\fontsize{8}{10}\selectfont}

\fancypagestyle{firststyle}{%
  \fancyhf{}%
  \fancyhead[L]{\includegraphics[width=90pt]{assets/logo}}%
  \fancyhead[R]{\if\relax\the\paperurl\relax\else
    \href{\the\paperurl}{\color{kaistblue}\fontsize{8}{10}\selectfont\itshape\the\paperurl}\fi}%
  \fancyfoot[L]{\footerfont\itshape\the\correspondingauthor}%
  \fancyfoot[R]{\footerfont\bfseries\the\reportnumber}%
  \renewcommand{\headrulewidth}{1pt}%
  \renewcommand{\footrulewidth}{1pt}%
}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[C]{\footerfont\@title}
\fancyfoot[R]{\footerfont\thepage}
\renewcommand{\headrulewidth}{1pt}
\renewcommand{\footrulewidth}{0pt}

\renewcommand\footnoterule{\kern 15pt\hrule width 2in\kern 2.6pt\vspace{4pt}}

%% Title and abstract
\renewcommand{\maketitle}{%
  \thispagestyle{firststyle}%
  \global\@topnum\z@ % keep floats from going above the title (as in article.cls)
  {\raggedright\color{kaistblue}\bfseries\fontsize{19}{23}\selectfont\@title\par}%
  \vskip11pt
  {\raggedright\@author\par}%
  \vskip5pt
  \noindent\rule{\textwidth}{1pt}\par
}

\renewenvironment{abstract}
  {\par\noindent\linespread{1.1}\selectfont\ignorespaces}
  {\par\bigskip}

%% Sections
\newcommand{\headingfont}{\color{kaistblue}\large\bfseries}
\titleformat{\section}{\headingfont}{\thesection.}{0.5em}{#1}
\titleformat{name=\section,numberless}{\headingfont}{}{0em}{#1}
\titleformat{\subsection}{\color{kaistblue}\bfseries}{\thesubsection.}{0.5em}{#1}
\titleformat{\subsubsection}{\color{kaistblue}\bfseries\itshape}{\thesubsubsection.}{0.5em}{#1}
\titlespacing*{\section}{0pc}{3ex plus4pt minus3pt}{5pt}
\titlespacing*{\subsection}{0pc}{2.5ex plus3pt minus2pt}{2pt}
\titlespacing*{\subsubsection}{0pc}{2ex plus2.5pt minus1.5pt}{2pt}

%% Captions
\captionsetup{
  font=small,
  labelsep=colon,
  figurename=\textbf{Figure},
  tablename=\textbf{Table},
  singlelinecheck=off,
}
