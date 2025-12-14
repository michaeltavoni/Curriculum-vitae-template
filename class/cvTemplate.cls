\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{class/cvTemplate}[2025/11/13 Michael Tavoni - Curriculum Vitae Template]

\newif\if@StyleA
\newif\if@StyleB

\DeclareOption{A}{\@StyleAtrue}
\DeclareOption{B}{\@StyleBtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

\RequirePackage{geometry, graphicx, tabularx, multicol, fancyhdr, xcolor, xparse, hyperref}
\geometry{
    paper=a4paper,
    top=1cm,
    bottom=1.5cm,
    right=0.5cm,
    left=0.5cm,
    % headheight=0cm,
    % headsep=0cm,
    % footskip=1.2cm,
    % showframe, showcrop
}
\hypersetup{
    colorlinks=true,
    linkcolor=black,
    filecolor=black,
    urlcolor=black,
}

\if@StyleA
    \InputIfFileExists{class/styleA.cls}{}{}
\fi

\if@StyleB
    \InputIfFileExists{styleB.cls}{}{}
\else
    \InputIfFileExists{class/styleA.cls}{}{}
\fi