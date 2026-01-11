{smcl}
{* *! version 1.0.1  15mar2023}{...}
{vieweralsosee "[D] frunalias" "mansection D frunalias"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] fralias" "help fralias"}{...}
{vieweralsosee "[D] frlink" "help frlink"}{...}
{vieweralsosee "[D] frames intro" "help frames intro"}{...}
{vieweralsosee "[D] merge" "help merge"}{...}
{vieweralsosee "[M-5] st_addalias()" "help mf_st_addalias"}{...}
{vieweralsosee "[M-5] st_isalias()" "help mf_st_isalias"}{...}
{viewerjumpto "Syntax" "frunalias##syntax"}{...}
{viewerjumpto "Description" "frunalias##description"}{...}
{viewerjumpto "Links to PDF documentation" "frunalias##linkspdf"}{...}
{p2colset 1 18 20 2}{...}
{p2col:{bf:[D] frunalias} {hline 2}}Change storage type of alias variables{p_end}
{p2col:}({mansection D frunalias:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmd:frunalias} [{varlist}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:frunalias} changes the storage type of alias variables identified in
{it:varlist} to that of the variable they reference in another frame.
If {it:varlist} is not specified, then all alias variables are changed.

{pstd}
{cmd:frunalias} ignores variables that do not have storage type {cmd:alias}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D frunaliasQuickstart:Quick start}

        {mansection D frunaliasRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.
{p_end}
