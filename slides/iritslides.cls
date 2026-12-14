% iritslides.cls -- trimmed version of the IRIT presentation class V1.05
% (original by Dominique Longin, 2025-05-14), kept to what the course deck uses.
%
% Options: english (default), french, and any beamer option
% (e.g. aspectratio=169 for the large 16:9 format).
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{iritslides}[2025/05/14 v1.05 IRIT slides (trimmed)]

\DeclareOption{english}{\PassOptionsToPackage{english}{babel}}
\DeclareOption{french}{\PassOptionsToPackage{main=french}{babel}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{beamer}}
\ExecuteOptions{english}
\ProcessOptions\relax

\LoadClass{beamer}

\RequirePackage[T1]{fontenc}
\RequirePackage{dejavu}
\RequirePackage{babel}
\RequirePackage{tikz}

%% Theme ---------------------------------------------------------------
\useoutertheme{infolines}          % section/subsection in the header
\useinnertheme{rectangles}         % square item bullets
\usefonttheme{professionalfonts}
\setbeamertemplate{navigation symbols}{}

%% Colours -------------------------------------------------------------
\definecolor{iritOrange}{RGB}{255,76,0}
\definecolor{iritBlue}{RGB}{0,57,79}

\setbeamercolor{structure}{fg=iritBlue}
\setbeamercolor{normal text}{fg=iritBlue}
\setbeamercolor{alerted text}{fg=iritOrange}
\setbeamercolor{item}{fg=iritOrange}
\setbeamercolor{section in head/foot}{fg=iritOrange}
\setbeamercolor{subsection in head/foot}{fg=iritOrange}
\setbeamercolor{author in head/foot}{fg=iritOrange}
\setbeamercolor{title in head/foot}{fg=iritOrange}
\setbeamercolor{date in head/foot}{fg=iritOrange}
\setbeamercolor{page number in head/foot}{fg=iritOrange}
\setbeamercolor{block title}{bg=iritOrange,fg=white}
\setbeamercolor{block title example}{bg=iritOrange,fg=white}
\setbeamertemplate{blocks}[rounded][shadow=true]

%% Footer: short author | short title | date | page --------------------
\setbeamertemplate{footline}{%
  \leavevmode%
  \hbox{%
    \begin{beamercolorbox}[wd=.26\paperwidth,ht=2.25ex,dp=1ex,center]{author in head/foot}%
      \insertshortauthor
    \end{beamercolorbox}%
    \begin{beamercolorbox}[wd=.37\paperwidth,ht=2.25ex,dp=1ex,center]{title in head/foot}%
      \insertshorttitle
    \end{beamercolorbox}%
    \begin{beamercolorbox}[wd=.26\paperwidth,ht=2.25ex,dp=1ex,right]{date in head/foot}%
      \insertshortdate{}
    \end{beamercolorbox}%
    \begin{beamercolorbox}[wd=.09\paperwidth,ht=2.25ex,dp=1ex,right]{page number in head/foot}%
      \usebeamertemplate*{page number in head/foot}
    \end{beamercolorbox}}%
  \vskip0pt}

%% Title page ----------------------------------------------------------
\setbeamerfont{title}{series=\bfseries,size=\LARGE}
\setbeamerfont{author}{series=\mdseries,size=\small}
\setbeamertemplate{title page}{%
  \includegraphics[width=\textwidth]{Pictures/Logos/cover_logo.png}
  \vskip0pt plus 1filll
  \begin{beamercolorbox}[sep=12pt,center]{part title}
    {\usebeamerfont{title}\inserttitle}\\[6pt]
    {\usebeamerfont{author}\insertauthor}
  \end{beamercolorbox}
  \vskip0pt plus 1filll}

%% Section pages: logo on the left, titles on the right ----------------
\setbeamerfont{section title}{series=\bfseries,size=\huge}
\setbeamerfont{subsection title}{series=\mdseries,size=\Large}
\setbeamertemplate{section page}{%
  \begin{minipage}{0.3\textwidth}
    \includegraphics[width=\textwidth]{Pictures/Logos/interlayer_logo.png}
  \end{minipage}%
  \begin{minipage}{0.7\textwidth}
    \begin{beamercolorbox}[sep=12pt,center]{part title}
      {\usebeamerfont{section title}\insertsection}\par
      {\usebeamerfont{subsection title}\insertsubsection}\par
    \end{beamercolorbox}
  \end{minipage}}
\setbeamertemplate{subsection page}{\usebeamertemplate{section page}}

% \sectionFrame[short title]{title}{subsection title}
\NewDocumentCommand{\sectionFrame}{O{#2} m m}{%
  \section[#1]{#2}\subsection{#3}%
  \begin{frame}[plain]\sectionpage\end{frame}}

% \subsectionFrame{subsection title}
\NewDocumentCommand{\subsectionFrame}{m}{%
  \subsection{#1}%
  \begin{frame}[plain]\subsectionpage\end{frame}}

%% Normal frames: small logo before the title, logo bottom right -------
\setbeamercolor{frametitle}{fg=iritBlue}
\setbeamerfont{frametitle}{series=\bfseries}
\setbeamertemplate{frametitle}{%
  \parbox[c]{1.6cm}{\includegraphics[width=1.5cm]{Pictures/Logos/slide_logo1.png}}%
  \parbox[c]{\dimexpr\textwidth-1.6cm\relax}{\insertframetitle}}

\logo{%
  \begin{tikzpicture}[overlay,remember picture]
    \node[left=0.1cm] at (current page.328)
      {\includegraphics[width=1cm]{Pictures/Logos/slide_logo2.png}};
  \end{tikzpicture}}

%% Cover slide is inserted automatically -------------------------------
\AtBeginDocument{\begin{frame}[plain]\titlepage\end{frame}}

%% Affiliation ---------------------------------------------------------
% \shortSignatureIRIT[X], X in {INSA, INUC, UPVD, UT1C, UT2J}
\NewDocumentCommand{\shortSignatureIRIT}{o}{%
  IRIT, Universit\'e de Toulouse, CNRS, Toulouse INP, UT3\IfValueT{#1}{, #1}}
