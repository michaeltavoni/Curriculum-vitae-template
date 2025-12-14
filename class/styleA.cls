\fancyhf{}
\renewcommand{\headrulewidth}{0pt}
\renewcommand{\footrulewidth}{0pt}
\setlength{\parindent}{0pt}

%% CMD: IMAGE & SETIMAGE %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\image}{}
\newif\ifimage
\imagefalse
\newcommand{\setimage}[1]{
    \imagetrue
    \renewcommand{\image}{#1}
}

%% CVSECTION %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newenvironment{cvsection}[1]{
    \noindent
    \rule{1.5cm}{0.15cm}
    {\large\textbf{#1}}\par
    \vspace{5pt}
}{
    \vspace{10pt}\par
}


%% ENV: HEADER %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ExplSyntaxOn
\tl_new:N   \l_header_subtitle_tl
\int_new:N  \l_header_columns_int
\bool_new:N \l_header_picture_bool
\keys_define:nn { header }
 {
   subtitle .tl_set:N = \l_header_subtitle_tl,
   subtitle .initial:n = Curriculum~vitae,

   name     .tl_set:N = \l_header_name_tl,

   columns  .int_set:N = \l_header_columns_int,
   columns  .initial:n = 0,

   picture  .bool_set:N = \l_header_picture_bool,
   picture  .initial:n = true,
 }
\NewDocumentEnvironment{header}{ O{} m}
 {
   \keys_set:nn { header } { #1 }
   \newcommand{\birthday}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/birthday.png} & ##1
        \end{tabular}\par
    }
    \NewDocumentCommand{\adress}{O{black} m}{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=3mm]{class/assets/address.png} & \href{http://maps.google.com/?q=##2}{\textcolor{##1}{##2}}
        \end{tabular}\par
    }
    \newcommand{\phone}[1]{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/mobile.png} & ##1
        \end{tabular}\par
    }
    \NewDocumentCommand{\mail}{O{black} m}{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/mail.png} & \href{mailto:##2}{\textcolor{##1}{##2}}
        \end{tabular}\par
    }
    \NewDocumentCommand{\linkedin}{O{black} m}{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/linkedin.png} & \href{http://##2}{\textcolor{##1}{##2}}
        \end{tabular}\par
    }
    \NewDocumentCommand{\github}{O{black} m}{
        \begin{tabular}{p{4mm}l}
            \includegraphics[width=4mm]{class/assets/github.png} & \href{http://##2}{\textcolor{##1}{##2}}
        \end{tabular}\par
    }
   \bool_if:NTF \l_header_picture_bool
    {
     \begin{minipage}[t]{0.75\linewidth}
       \vspace{0pt}
       {\Huge\textbf{#2}}\par
       \vspace{5pt}
       {\Large \l_header_subtitle_tl}\par
       \vspace{8pt}

       \int_compare:nNnTF { \l_header_columns_int } > { 1 }
         { \begin{multicols}{\l_header_columns_int} }
         { }
    }
    {
     {\Huge\textbf{ #2}}\par
     \vspace{5pt}
     {\Large \l_header_subtitle_tl}\par
     \vspace{8pt}

     \int_compare:nNnTF { \l_header_columns_int } > { 1 }
       { \begin{multicols}{\l_header_columns_int} }
       { }
    }
 }
 {
   \int_compare:nNnTF { \l_header_columns_int } > { 1 }
     { \end{multicols} }
     { }
   \bool_if:NT \l_header_picture_bool
    {
     \end{minipage}
     \hfill
     \begin{minipage}[t]{0.20\linewidth}
       \vspace{0pt}
       \ifimage
         \includegraphics[width=\linewidth]{\image}
       \fi
     \end{minipage}
    }
   \vspace{12pt}\par
 }
\ExplSyntaxOff


%% CMD: TITLE, SUBTITLE, INFO %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand{\title}[1]{\textbf{#1}}
\newcommand{\subtitle}[1]{#1}
\newcommand{\info}[1]{
    \par\vspace{3pt}
    #1
    }

%% CMD: ELEMENT %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\timeline}[2]{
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
    \vspace{10pt}\par
}

%% CMD: TWOENTRY %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\twoentry}[2]{
    \textbf{#1} (#2)
    \vspace{3pt}\par
}

%% CMD: SKILLS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\skills}[2]{
    \textbf{#1}: #2
    \vspace{3pt}\par
}

%% ENV: BULLETPOINT %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newenvironment{bulletpoint}{  
    \begin{list}{\labelitemi}{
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
    }
}{
    \end{list}
}

%% CMD: PRIVACY %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\privacy}{
    \begin{cvsection}{Privacy}
        \textit{Autorizzo il trattamento dei miei dati personali ai sensi del D. Lgs. 196/2003 e del Regolamento UE 2016/679.}
    \end{cvsection}
}

%% CMD: SIGNATURE %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\signature}[1]{
    \vfill
    \begin{flushright}
        \begin{minipage}{0.2\textwidth}
            \includegraphics[width=\linewidth]{#1}
        \end{minipage}
    \end{flushright}
}

\ExplSyntaxOff