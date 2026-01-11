{smcl}
{* *! version 1.0.1  15mar2023}{...}
{vieweralsosee "[D] fralias" "mansection D fralias"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frlink" "help frlink"}{...}
{vieweralsosee "[D] frget" "help frget"}{...}
{vieweralsosee "[D] frunalias" "help frunalias"}{...}
{vieweralsosee "[D] frames intro" "help frames intro"}{...}
{vieweralsosee "[D] merge" "help merge"}{...}
{vieweralsosee "[M-5] st_addalias()" "help mf_st_addalias"}{...}
{vieweralsosee "[M-5] st_isalias()" "help mf_st_isalias"}{...}
{viewerjumpto "Syntax" "fralias##syntax"}{...}
{viewerjumpto "Description" "fralias##description"}{...}
{viewerjumpto "Links to PDF documentation" "fralias##linkspdf"}{...}
{viewerjumpto "Options" "fralias##options"}{...}
{viewerjumpto "Examples" "fralias##examples"}{...}
{viewerjumpto "Stored results" "fralias##results"}{...}
{p2colset 1 16 18 2}{...}
{p2col:{bf:[D] fralias} {hline 2}}Alias variables from linked frames{p_end}
{p2col:}({mansection D fralias:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
Add alias variables

{p 8 16 2}
{cmd:fralias add} {varlist}{cmd:,}
	{opt from(linkname)}
	[{it:rename_options}] {bind:     (1)}

{p 8 19 2}
{cmd:fralias add} {it:newalias1} {cmd:=} {it:{help varname:varname1}}{break}
                  [{it:newalias2} {cmd:=} {it:varname2} [...]]{cmd:,}
		  {opt from(linkname)}{bind:   (2)}


{pstd}
Describe alias variables

{p 8 16 2}
{cmd:fralias describe} [{varlist}]


{marker linkname}{...}
{phang}
{it:linkname} is the name of a {it:linkvar} in the current frame that
was created by {cmd:frlink};  see {manhelp frlink D}.

{synoptset 20}{...}
{synopthdr:rename_options}
{synoptline}
{synopt:{opth pre:fix(strings:string)}}prefix new alias names with {it:string}{p_end}
{synopt:{opth suf:fix(strings:string)}}suffix new alias names with {it:string}{p_end}
{synopt:{opth exclude(varlist)}}exclude specified variables{p_end}
{synoptline}
{p 4 6 2}
{cmd:collect} is allowed; see {help prefix}.

{phang}
Syntax 1 defines aliases for the variable names specified by
	{it:varlist} from the frame linked by {it:linkname}.

{phang}
Syntax 2 defines alias {it:newalias1} in the current frame to be a
	reference to {it:varname1} from the frame linked by {it:linkname}.
	Similarly, alias {it:newalias2} is a reference to {it:varname2}
        and so on.


{marker description}{...}
{title:Description}

{pstd}
{cmd:fralias} {cmd:add} defines variable aliases, names that reference
variables in a linked frame.  An alias defined by {cmd:fralias} {cmd:add} is a
variable that behaves like a copy of a variable from a linked frame, which you
could obtain from {helpb frget}.  Unlike a copy, however, an alias uses very
little memory, and you cannot modify its observations.  Almost all of Stata's
statistical and data-management commands allow you to specify an alias just as
you would specify the name of a variable in the current frame.

{pstd}
{cmd:fralias} {cmd:describe} produces a summary of the alias variables in the
current frame.

{pstd}
See {manhelp frames_intro D:frames intro} if you do not know what a frame is.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection D fraliasQuickstart:Quick start}

        {mansection D fraliasRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opth from:(fralias##linkname:linkname)} specifies the identity of the linked
frame from which variables are aliased.  Linkages to frames are created by the
{helpb frlink} command.  Linkages are usually named for the frame to which they
link.  Linkage {cmd:counties} links to frame {cmd:counties}, and so you specify
{cmd:from(counties)}.  If linkage {cmd:c} links to frame {cmd:counties}, you
specify {cmd:from(c)}.  {cmd:from()} is required.

{phang}
{opth prefix:(strings:string)}
    specifies a string to be prefixed to the names of
    the new aliases created in the current frame.  Say that you type 

            {cmd:. fralias add inc*, from(counties)}

{pmore}
    to define aliases for variables {cmd:income} and {cmd:income_family}.
    If variable {cmd:income} already exists in the current frame, the command
    would issue an error message to that effect and alias neither variable.  To
    alias the two variables, you could type

            {cmd:. fralias add inc*, from(counties) prefix(c_)}

{phang}
    Then the new aliases would be named 
    {cmd:c_income} and {cmd:c_income_family}.

{phang}
{opth suffix:(strings:string)}
    works like {opt prefix(string)}, the difference being that 
    the string is suffixed rather than prefixed to the alias names. 
    Both options may be specified if you wish. 

{phang}
{opth exclude:(varlist)}
   specifies variables that are not to be aliased.  An example of the
   option is

            {cmd:. fralias add *, from(counties) exclude(emp*)}

{pmore}
    All variables except variables starting with {cmd:emp} would 
    get an alias.
    More correctly, all variables except {cmd:emp*}, {cmd:_*}, and the
    {help frlink:match variables} would be aliased because
    {cmd:fralias} {cmd:add} always omits the underscore and match
    variables.  See the
    {mansection D fraliasRemarksandexamplesexplain:explanation} in
    {bf:[D] fralias}.


{marker examples}{...}
{title:Examples}

{pstd}
Alias variables {cmd:v1}, {cmd:v2}, and {cmd:v3} from another frame linked
to by linkage {cmd:lnk}{p_end}
{phang2}{cmd:. fralias add v1 v2 v3, from(lnk)}

{pstd}
Alias variables {cmd:v4} and {cmd:v5} via linkage {cmd:lnk},
naming them {cmd:newv4}
and {cmd:newv5} in the current frame{p_end}
{phang2}{cmd:. fralias add newv4=v4 newv5=v5, from(lnk)}

{pstd}
Alias all variables via linkage {cmd:lnk}, prefixing them with
{cmd:l_}{p_end}
{phang2}{cmd:. fralias add *, from(lnk) prefix(l_)}

{pstd}
Alias all variables via linkage {cmd:lnk}, excluding those matching
pattern {cmd:ind*}{p_end}
{phang2}{cmd:. fralias add *, from(lnk) exclude(ind*)}

{pstd}
Report on all the alias variables in the current frame{p_end}
{phang2}{cmd:. fralias describe}

{pstd}
Report on the alias variables starting with {cmd:l_}
{p_end}
{phang2}{cmd:. fralias describe l_*}


{marker results}{...}
{title:Stored results}

{pstd}
{cmd:fralias} {cmd:add} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Scalars}{p_end}
{synopt :{cmd:r(k)}}number of aliases created{p_end}

{p2col 5 15 19 2: Macros}{p_end}
{synopt :{cmd:r(newlist)}}new aliases in the current frame{p_end}
{synopt :{cmd:r(srclist)}}variables aliased from linked frame{p_end}
{synopt :{cmd:r(excluded)}}variables not aliased from linked frame{p_end}
{synopt :{cmd:r(dups)}}variables already present in the current frame{p_end}
{synopt :{cmd:r(notfound)}}variables not found in the linked frame{p_end}
{p2colreset}{...}

{pstd}
{cmd:r(dups)} is present only if {cmd:fralias} {cmd:add} exits with an error
message because a prospective new alias name already exists in the
current frame.

{pstd}
{cmd:r(notfound)} is present only for syntax 2 when {cmd:fralias} {cmd:add}
exits with an error message because a {it:varname} is not found in the linked
frame.


{pstd}
{cmd:fralias} {cmd:describe} stores the following in {cmd:r()}:

{synoptset 15 tabbed}{...}
{p2col 5 15 19 2: Macros}{p_end}
{synopt :{cmd:r(varlist)}}alias variables in the current frame{p_end}
{p2colreset}{...}
