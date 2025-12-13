\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cvTemplate}[2025/11/13 Michael Tavoni - Curriculum Vitae Template]

\newif\if@StyleA
\newif\if@StyleB

\DeclareOption{A}{\@StyleAtrue}
\DeclareOption{B}{\@StyleBtrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass{article}

\RequirePackage{geometry, graphicx, tabularx, multicol, fancyhdr, xcolor}
\geometry{
    top=1cm,
    bottom=1.5cm,
    right=1cm,
    left=1cm,
    headheight=0cm,
    headsep=0cm,
    footskip=1.2cm
}

\if@StyleA
    \InputIfFileExists{class/styleA.cls}{}{}
\fi

\if@StyleB
    \InputIfFileExists{styleB.cls}{}{}
\else
    \InputIfFileExists{class/styleA.cls}{}{}
\fi