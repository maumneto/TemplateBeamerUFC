%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% UFC Beamer Class File
%% author: Maurício Moreira Neto
%% description: This file creates a custom beamer class for the Federal University of Ceará (UFC).
%% It was used the same color hue as the university emblem.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
% the release workflow writes the date and the version here, from the git tag
\ProvidesClass{libs/ufc_format}[2026/12/27 dev ufc template beamer]

\PassOptionsToPackage{svgnames}{xcolor} 
% Default options come first, so the ones given in \documentclass prevail
% (e.g. aspectratio=169, 12pt, handout).
\PassOptionsToClass{compress, 10pt}{beamer}
% shape of the slides: square (4:3, default) or widescreen (16:9)
\DeclareOption{square}{\PassOptionsToClass{aspectratio=43}{beamer}}
\DeclareOption{widescreen}{\PassOptionsToClass{aspectratio=169}{beamer}}
% type of the presentation: each one is defined in libs/ufc_<type>.tex
\newcommand{\ufc@type}{}
\DeclareOption{aula}{\renewcommand{\ufc@type}{aula}}
\DeclareOption{seminario}{\renewcommand{\ufc@type}{seminario}}
\DeclareOption{defesa}{\renewcommand{\ufc@type}{defesa}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ProcessOptions\relax
\LoadClass{beamer}

%% Putting the background image in the frames
% opacity: 0 hides the image and 1 shows it as in the file
% (a PDF, since LaTeX decodes a transparent PNG again in every compilation)
\newcommand{\backgroundopacity}{0.35}
\usebackgroundtemplate{\tikz\node[inner sep=0pt, opacity=\backgroundopacity]
  {\includegraphics[width=1.7\paperwidth]{libs/logoUFCbackground.pdf}};}
% The footer and the title slide show the official signature
\logo{\includegraphics[height=0.55cm]{libs/emblemufc.pdf}}
\titlegraphic{\includegraphics[height=1.1cm]{libs/emblemufc.pdf}}

%% Packages Used
\RequirePackage[utf8]{inputenc}
\RequirePackage[brazil]{babel}
\RequirePackage{graphicx}
\RequirePackage{hyperref}
\RequirePackage{microtype}
\RequirePackage[T1]{fontenc}
% Fira when it is installed (TeX Live full, Overleaf), otherwise Helvetica
\IfFileExists{FiraSans.sty}{\RequirePackage[lining]{FiraSans}}{\RequirePackage{helvet}}
\IfFileExists{FiraMono.sty}{\RequirePackage[lining, scale=0.9]{FiraMono}}{}
\RequirePackage{pdfpages}
\RequirePackage{tikz}
\RequirePackage{tcolorbox}
\tcbuselibrary{skins}
\RequirePackage{array}
\RequirePackage{colortbl}
\RequirePackage{graphicx}
\RequirePackage{fancybox}
\RequirePackage[footnotesize,hang]{caption}
% Option management
\RequirePackage{beamerbaseoptions}


% colors taken from the UFC coat of arms (brasao1_horizontal_cor), see also
% https://secom.ufc.br/pt/identidade-visual-da-ufc/
\definecolor{blue_theme}{RGB}{0, 94, 149}  % shield
\definecolor{yellow}{RGB}{226, 191, 63}    % band and torches
\definecolor{black}{RGB}{0, 0, 0}
\definecolor{white}{RGB}{255, 255, 255}
\definecolor{red}{RGB}{206, 48, 24}        % flames, darkened to be readable over white
\definecolor{green_ufc}{RGB}{0, 143, 54}   % carnauba leaves

% style of the blocks ufc
\beamerboxesdeclarecolorscheme{blockUFC}{blue_theme}{white}
\beamer@autopdfinfotrue
\beamer@notesnormalstrue


\usecolortheme[named=blue_theme]{structure}

\setbeamertemplate{navigation symbols}{}
\setbeamertemplate{sidebar right}{} % the logo is in the footer
\setbeamertemplate{itemize items}[circle]
\setbeamertemplate{section in toc}[sections numbered]
\setbeamerfont{section in toc}{series=\bfseries}

%% ---------- title slide -----------------------
\setbeamercolor{title}{fg=white, bg=blue_theme}
\setbeamercolor{subtitle}{fg=white}
\setbeamerfont{title}{size=\huge, series=\bfseries}
\setbeamerfont{subtitle}{size=\large, series=\mdseries}

% fields of the title slide that belong to a type of presentation
% \ufc@newfield{name} creates the command \name{value}
\newcommand{\ufc@newfield}[1]{%
  \@namedef{ufc@#1}{}%
  \long\@namedef{#1}##1{\@namedef{ufc@#1}{##1}}%
}
\setbeamerfont{title field}{size=\small}
% \ufc@field{Label}{name} prints the field, unless it is empty
\newcommand{\ufc@field}[2]{%
  \expandafter\ifx\csname ufc@#2\endcsname\@empty\else
    {\usebeamerfont{title field}\textbf{#1:} \@nameuse{ufc@#2}\par}%
  \fi
}
% shown between the author and the institute, redefined by each type
\newcommand{\ufc@titlefields}{}
% everything below the blue panel
\newcommand{\ufc@titlebody}{%
  {\usebeamerfont{author}\bfseries\insertauthor\par}
  \vskip0.15cm
  \ufc@titlefields
  {\usebeamerfont{institute}\insertinstitute\par}
  \vskip0.25cm
  {\usebeamerfont{date}\insertdate\par}
}

% blue panel with the title, which grows with it, and the other fields below
\newsavebox{\ufc@titlebox}
\newlength{\ufc@panelheight}
\setbeamertemplate{title page}{%
  \begin{lrbox}{\ufc@titlebox}%
    \begin{minipage}{\textwidth}
      \raggedright
      {\usebeamerfont{title}\usebeamercolor[fg]{title}\inserttitle\par}
      \ifx\insertsubtitle\@empty\else
        \vskip0.2cm
        {\usebeamerfont{subtitle}\usebeamercolor[fg]{subtitle}\insertsubtitle\par}
      \fi
    \end{minipage}%
  \end{lrbox}%
  \setlength{\ufc@panelheight}{\dimexpr\ht\ufc@titlebox+\dp\ufc@titlebox+1.6cm\relax}%
  \ifdim\ufc@panelheight<0.45\paperheight \setlength{\ufc@panelheight}{0.45\paperheight}\fi
  \usebeamercolor{title}%
  \begin{tikzpicture}[remember picture, overlay, inner sep=0pt]
    \fill[title.bg] (current page.north west) rectangle ([yshift=-\ufc@panelheight]current page.north east);
    \fill[yellow] ([yshift=-\ufc@panelheight]current page.north west) rectangle ++(\paperwidth, -0.08cm);
    \node[anchor=south west] at ([xshift=\beamer@leftmargin, yshift=0.6cm-\ufc@panelheight]current page.north west)
      {\usebox{\ufc@titlebox}};
    \node[anchor=north west] at ([xshift=\beamer@leftmargin, yshift=-0.6cm-\ufc@panelheight]current page.north west)
      {\begin{minipage}{\textwidth}
        \raggedright
        \ufc@titlebody
      \end{minipage}};
    \node[anchor=south east] at ([xshift=-\beamer@rightmargin, yshift=0.6cm]current page.south east)
      {\inserttitlegraphic};
  \end{tikzpicture}%
}

%% ---------- top of the slides -----------------
\setbeamercolor{section in head/foot}{fg=black!60}
\setbeamerfont{section in head/foot}{size=\scriptsize}
\setbeamertemplate{headline}{%
  \begin{beamercolorbox}[wd=\paperwidth, ht=0.45cm, dp=0.1cm, leftskip=\beamer@leftmargin]{section in head/foot}%
    \usebeamerfont{section in head/foot}\strut\insertsectionhead
  \end{beamercolorbox}%
}

\setbeamercolor{frametitle}{fg=blue_theme}
\setbeamerfont{frametitle}{size=\Large, series=\bfseries}
\setbeamertemplate{frametitle}{%
  \nointerlineskip
  \begin{beamercolorbox}[wd=\paperwidth, leftskip=\beamer@leftmargin, rightskip=\beamer@rightmargin plus 1fil]{frametitle}%
    \usebeamerfont{frametitle}\strut\insertframetitle\strut\par
    \ifx\insertframesubtitle\@empty\else
      {\usebeamerfont{framesubtitle}\usebeamercolor[fg]{framesubtitle}\insertframesubtitle\strut\par}%
    \fi
    \nointerlineskip\vskip0.05cm
    {\color{yellow}\rule{1.2cm}{0.07cm}}%
  \end{beamercolorbox}%
}

%% ---------- bottom of the slides --------------
\setbeamercolor{footline}{fg=black!60}
\setbeamerfont{footline}{size=\scriptsize}

% part of the presentation already shown. The total of frames is only known after
% the first compilation, so the bar is limited to the width of the slide.
\newcommand{\ufc@progress}{%
  \ifnum\c@framenumber<\inserttotalframenumber\space
    \dimexpr\paperwidth*\c@framenumber/\inserttotalframenumber\relax
  \else
    \paperwidth
  \fi
}
\setbeamertemplate{footline}{%
  \begin{beamercolorbox}[wd=\paperwidth, ht=0.62cm, dp=0.2cm, leftskip=\beamer@leftmargin, rightskip=\beamer@rightmargin]{footline}%
    \usebeamerfont{footline}%
    \raisebox{-0.1cm}{\insertlogo}\hfill
    \insertshortauthor\ifx\insertshorttitle\@empty\else\ \textperiodcentered\ \insertshorttitle\fi
    \hfill
    {\color{blue_theme}\bfseries\insertframenumber}\,/\,\inserttotalframenumber
  \end{beamercolorbox}%
  \nointerlineskip
  \hbox to\paperwidth{\color{blue_theme}\vrule width\ufc@progress height0.06cm\color{black!10}\leaders\vrule height0.06cm\hfill}%
}
\mode
<all>

% command of the example
% \example{...} highlights a text, and \begin{example}...\end{example} is still the
% Beamer environment. Both accept overlays, such as \example<2>{...}.
\let\ufc@exampleenv\example
\newcommand<>{\ufc@exampletext}[1]{{\only#2{\color{blue_theme}\bfseries}#1}}
\def\ufc@examplename{example}
\protected\def\example{%
  \ifx\@currenvir\ufc@examplename
    \let\example\ufc@exampletext % inside the environment, \example is the command
    \expandafter\ufc@exampleenv
  \else
    \expandafter\ufc@exampletext
  \fi
}
% plain text in the PDF bookmarks when \example is used in a \section
\pdfstringdefDisableCommands{\let\example\@firstofone}
% command of the emphases 
% (it accepts overlays, such as \emph<2>{...})
\renewcommand<>{\emph}[1]{{\only#2{\color{red}\bfseries}#1}}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% create the blocks of the beamer template

% flat box with a colored bar on the left: \begin{ufcbox}{color}...\end{ufcbox}
\newtcolorbox{ufcbox}[1]{enhanced, frame hidden, sharp corners, boxrule=0pt,
  colback=#1!7, borderline west={0.09cm}{0pt}{#1},
  left=0.3cm, right=0.2cm, top=0.12cm, bottom=0.12cm,
  before skip=0.25cm, after skip=0.25cm}

% the color of each block is the bg of its title
\setbeamercolor*{block title}{fg=white, bg=blue_theme}
\setbeamercolor*{block title alerted}{fg=white, bg=red}
\setbeamercolor*{block title example}{fg=white, bg=green_ufc}

% #1: suffix of the beamer color
\newcommand{\ufc@blockbegin}[1]{%
  \usebeamercolor{block title#1}%
  \usebeamercolor*{normal text}% otherwise the lists would use the white fg of the title
  \begin{ufcbox}{block title#1.bg}%
    \ifx\insertblocktitle\@empty\else
      {\usebeamerfont{block title}\bfseries\color{block title#1.bg!85!black}\insertblocktitle\par}\vskip0.08cm
    \fi
}
\setbeamertemplate{block begin}{\ufc@blockbegin{}}
\setbeamertemplate{block end}{\end{ufcbox}}
\setbeamertemplate{block alerted begin}{\ufc@blockbegin{ alerted}}
\setbeamertemplate{block alerted end}{\end{ufcbox}}
\setbeamertemplate{block example begin}{\ufc@blockbegin{ example}}
\setbeamertemplate{block example end}{\end{ufcbox}}


% creating the environment the block
\usepackage{etoolbox}
\AtBeginEnvironment{exampleblock}{%
  \setbeamercolor{itemize item}{fg=green_ufc!70}
}
\AtBeginEnvironment{alertblock}{%
  \setbeamercolor{itemize item}{fg=red!70}
}
\AtBeginEnvironment{block}{%
  \setbeamercolor{itemize item}{fg=blue_theme!70}
}

% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% determine some color for the text
\setbeamercolor*{normal text}{fg=black,bg=white}
\setbeamercolor*{example text}{fg=green_ufc}
\setbeamercolor*{alerted text}{fg=red}
\setbeamercolor{itemize item}{fg=blue_theme!70}
\setbeamercolor{enumerate item}{fg=blue_theme}
\setbeamercolor{bibliography entry author}{fg=black}
\setbeamercolor{bibliography entry title}{fg=black}
\setbeamercolor{bibliography entry location}{fg=black}
\setbeamercolor{bibliography entry note}{fg=black}
\setbeamercolor{success}{fg=green_ufc}

% create the alert, the simple and the success boxes
\newcommand{\alertbox}[1]{\begin{ufcbox}{red}#1\end{ufcbox}}
\newcommand{\simplebox}[1]{\begin{ufcbox}{blue_theme}#1\end{ufcbox}}
\newcommand{\successbox}[1]{\begin{ufcbox}{green_ufc}#1\end{ufcbox}}

% create the source of the image
\newcommand{\source}[1]{
    \caption*{\textcolor{blue_theme}{Fonte:} {#1}} 
}

% create a command for UFC
\newcommand{\ufc}{
  \bfseries
  \normalsize{Universidade Federal do Ceará}
}

% department command
\newcommand{\department}[1]{
    \vspace*{0.2cm}
    \bfseries
    \normalsize{#1}
}

% 
\newcommand{\email}[1]{
    \texttt{\href{mailto:#1}{#1}}%
}

% commands of the chosen type. Without a type nothing is loaded.
\ifx\ufc@type\@empty\else
  \input{libs/ufc_\ufc@type.tex}
\fi
