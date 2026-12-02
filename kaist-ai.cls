% KAIST AI technical report class for arXiv (pdfLaTeX).
%
% Derived from the UC Berkeley RAIL tech report template, itself an edited
% version of the Google DeepMind tech report template (obtained from tex
% sources of Google DeepMind arXiv papers).
%
% Licence: Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kaist-ai}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions
\LoadClass{article}

% Fonts and language
\RequirePackage[T1]{fontenc}                    % 8-bit font encoding (hyphenation, copy-paste)
\RequirePackage[english]{babel}                 % English hyphenation rules
\RequirePackage{kotex}                          % Korean (Hangul) support
\RequirePackage{XCharter}                       % Main text font (Charter)
\RequirePackage[scaled=1.1]{zlmtt}              % Typewriter font sized to match Charter
\RequirePackage[tracking=smallcaps,patch=none]{microtype} % Finer spacing and justification

% Math
\RequirePackage{amsmath}                        % align, cases, \text, etc.
\RequirePackage{amssymb}                        % \mathbb, extra symbols
\RequirePackage{amsthm}                         % \newtheorem, proof environment
\RequirePackage{mathtools}                      % amsmath extensions (\coloneqq, \DeclarePairedDelimiter)
\RequirePackage{bm}                             % Bold math symbols (\bm{\theta})
\RequirePackage{nicefrac}                       % Inline fractions (\nicefrac{1}{2})

% Colors and figures
\RequirePackage[table]{xcolor}                  % Colors, \rowcolor/\cellcolor in tables
\RequirePackage{graphicx}                       % \includegraphics
\RequirePackage{caption}                        % Caption styling
\RequirePackage{subcaption}                     % Sub-figures/tables (subfigure environment)
\RequirePackage{wrapfig}                        % Figures wrapped by text
\RequirePackage{float}                          % [H] placement option
\RequirePackage{adjustbox}                      % Resize wide tables/figures to fit

% Tables
\RequirePackage{booktabs}                       % \toprule, \midrule, \bottomrule
\RequirePackage{tabularx}                       % Tables with auto-width X columns
\RequirePackage{multirow}                       % Cells spanning multiple rows
\RequirePackage{makecell}                       % Line breaks inside cells (\makecell)

% Algorithms, code, boxes
\RequirePackage{algorithm}                      % Floating algorithm environment
\RequirePackage{algpseudocode}                  % Pseudocode (\State, \For, \If)
\RequirePackage{listings}                       % Code listings
\RequirePackage{tcolorbox}                      % Colored boxes (e.g., LLM prompts)
\RequirePackage{pifont}                         % Dingbats (\ding{51} check, \ding{55} cross)

% Layout
\RequirePackage[left=2.2cm, right=2.2cm, top=3cm, bottom=3cm,
  headheight=40pt, headsep=20pt, a4paper]{geometry} % Page size and margins
\RequirePackage{enumitem}                       % List spacing
\RequirePackage{fancyhdr}                       % Headers and footers
\RequirePackage[explicit]{titlesec}             % Section heading styles
\RequirePackage{authblk}                        % Authors and affiliations

% Citations and links (hyperref and cleveref must come last)
\RequirePackage[authoryear, round]{natbib}      % Author-year citations (\citet, \citep)
\RequirePackage{hyperref}                       % Clickable links
\RequirePackage{cleveref}                       % Smart references (\cref -> "Figure 1")

\definecolor{kaistblue}{HTML}{004191}
\hypersetup{colorlinks=true, allcolors=kaistblue}

\setlength{\parskip}{0.5\baselineskip}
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
  \fancyhead[R]{\href{\the\paperurl}{\color{kaistblue}\fontsize{8}{10}\selectfont\itshape\the\paperurl}}%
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
  \vspace*{5pt}%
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
