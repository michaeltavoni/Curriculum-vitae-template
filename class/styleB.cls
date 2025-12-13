\fancyhf{}
\fancyfoot[RO]{\thepage}
\fancyfoot[LE]{\thepage}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
\setlength{\parindent}{0pt}

\newcommand{\image}{}

\newif\ifimage
\imagefalse
\newcommand{\setimage}[1]{
    \imagetrue
    \renewcommand{\image}{#1}
}

\newenvironment{cvsection}[1]{
    \noindent
    \rule{1.5cm}{0.15cm}
    {\large\textbf{#1}}

    \vspace{5pt}
}{
    \vspace{10pt}

}

\newenvironment{bulletpoint}
  {\begin{list}{\labelitemi}
    {
     \setlength{\topsep}{0pt}
     \setlength{\parsep}{1.5pt}
     \setlength{\parskip}{0pt}
     \setlength{\labelwidth}{0.8em}  
     \setlength{\labelsep}{0.4em}    
     \setlength{\leftmargin}{1.2em}  
     \setlength{\rightmargin}{0pt}
     \setlength{\itemsep}{1pt}
     \setlength{\itemindent}{0pt}
     \setlength{\listparindent}{0pt}
    }}
  {\end{list}}

\newenvironment{header}[1]{
    \newcommand{\birthday}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/birthday.png} & ##1
        \end{tabular}\\
    }
    \newcommand{\adress}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=3mm]{class/assets/address.png} & ##1
        \end{tabular}\\
    }
    \newcommand{\phone}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/mobile.png} & ##1
        \end{tabular}\\
    }
    \newcommand{\mail}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/mail.png} & ##1
        \end{tabular}\\
    }
    \newcommand{\linkedin}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/linkedin.png} & ##1
        \end{tabular}\\
    }
    \begin{minipage}[t]{0.80\textwidth}
        \vspace{0pt}
        {\textbf{\Huge #1}}
        \vspace{5pt}

        {\Large Curriculum vitae}
        \vspace{8pt}
    
}{
    \end{minipage}
    \begin{minipage}[t]{0.2\textwidth}
        \vspace*{-\baselineskip}
        \ifimage
            \setlength{\fboxrule}{0.78pt}
            % \fbox{\includegraphics[width=\linewidth]{\image}}
            \includegraphics[width=\linewidth]{\image}
        \fi
    \end{minipage}
    \vspace{12pt}

}

\newcommand{\titlem}[1]{\textbf{#1}}
\newcommand{\subtitle}[1]{#1}
\newcommand{\generic}[1]{
    
    \vspace{3pt}
    #1
    }

\newcommand{\element}[2]{
    \begin{minipage}[t]{0.18\linewidth}
        \begin{center}
            #1
        \end{center}
    \end{minipage}
    \begin{minipage}[t]{0.80\linewidth}
        \begin{flushleft}
            #2
        \end{flushleft}
    \end{minipage}
    \vspace{10pt}

}

\newcommand{\elementbis}[2]{
    \textbf{#1} (#2)
    \vspace{3pt}

}

\newcommand{\elementtris}[2]{
    \textbf{#1}: #2
    \vspace{3pt}

}

\newcommand{\elementquater}[1]{
    #1

}

\newenvironment{interessi}[1]{
    \begin{cvsection}{#1}
        \vspace{-10pt}
        \begin{multicols}{2}
            \begin{itemize}
}{
            \end{itemize}
        \end{multicols}
    \end{cvsection}
}

\newcommand{\privacy}{
    \begin{cvsection}{Privacy}
        \textit{Autorizzo il trattamento dei miei dati personali ai sensi del D. Lgs. 196/2003 e del Regolamento UE 2016/679.}
    \end{cvsection}
}

\newcommand{\signature}[1]{
    \vfill
    \begin{flushright}
        \begin{minipage}{0.2\textwidth}
            \includegraphics[width=\linewidth]{#1}
        \end{minipage}
    \end{flushright}
}