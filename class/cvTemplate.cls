\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{cvTemplate}[2025/11/13 Michael Tavoni - Curriculum Vitae Template]

\LoadClass{article}
\RequirePackage{geometry, graphicx, tabularx, multicol, fancyhdr, xcolor}
\geometry{
    top=0.5cm,
    bottom=1.5cm,
    right=1cm,
    left=1cm,
    headheight=0cm,
    headsep=0cm,
    footskip=1.2cm
}


\newif\if@StyleA
\newif\if@StyleB

\DeclareOption{A}{\@StyleAtrue}
\DeclareOption{B}{\@StyleBtrue}

\ProcessOptions\relax

\if@StyleA
    \InputIfFileExists{class/styleA.cls}{}{}
\fi

\if@StyleB
    \InputIfFileExists{styleB.cls}{}{}
\else
    \InputIfFileExists{class/styleA.cls}{}{}
\fi



