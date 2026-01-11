{smcl}
{* *! version 1.2.0  27feb2023}{...}
{vieweralsosee "[G-2] set scheme" "mansection G-2 setscheme"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[G-3] scheme_option" "help scheme_option"}{...}
{vieweralsosee "[G-4] Schemes intro" "help schemes"}{...}
{viewerjumpto "Syntax" "set_scheme##syntax"}{...}
{viewerjumpto "Description" "set_scheme##description"}{...}
{viewerjumpto "Links to PDF documentation" "set_scheme##linkspdf"}{...}
{viewerjumpto "Option" "set_scheme##option"}{...}
{viewerjumpto "Remarks" "set_scheme##remarks"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[G-2] set scheme} {hline 2}}Set default scheme{p_end}
{p2col:}({mansection G-2 setscheme:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}
{cmdab:q:uery}
{cmdab:graph:ics}

{p 8 16 2}
{cmd:set}
{cmd:scheme}
{it:{help schemes intro:schemename}}
[{cmd:,} {cmdab:perm:anently}]


{marker description}{...}
{title:Description}

{pstd}
{cmd:query} {cmd:graphics} shows the graphics settings, which includes
the graphics scheme.

{pstd}
{cmd:set} {cmd:scheme} allows you to set the graphics scheme to be used.
The default setting is {cmd:stcolor}; it was {cmd:s2color} prior to
Stata 18.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection G-2 setschemeQuickstart:Quick start}

        {mansection G-2 setschemeRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker option}{...}
{title:Option}

{phang}
{cmd:permanently}
specifies that in addition to making the change right now,
the {cmd:scheme} setting be remembered and become the default setting when you
invoke Stata.


{marker remarks}{...}
{title:Remarks}

{pstd}
The graphics scheme specifies the overall look for the graph.
You can specify the scheme to be used for an individual graph
by specifying the {cmd:scheme()} option on the {cmd:graph} command,
or you can specify the scheme once and for all by using
{cmd:set scheme}.

{pstd}
See {manhelp schemes G-4:Schemes intro} for a description of schemes and a list
of available {it:schemenames}.

{pstd}
One of the available {it:schemenames} is {cmd:economist}, which roughly
corresponds to the style used by {it:The Economist} magazine.
If you wanted to make the {cmd:economist} scheme the default for the rest of
this session, you could type

	{cmd:. set scheme economist}

{pstd}
and if you wanted to make {cmd:economist} your default, even in subsequent
sessions, you could type

	{cmd:. set scheme economist, permanently}

{pstd}
Note that {cmd:cscript.ado} sets the scheme to {cmd:s2color8}.  Therefore, if
your do-file or ado-file calls {cmd:cscript.ado}, the scheme will be changed
to {cmd:s2color8}.  You can change the scheme by adding the {cmd:set scheme}
command after your {cmd:cscript} line.
{p_end}
