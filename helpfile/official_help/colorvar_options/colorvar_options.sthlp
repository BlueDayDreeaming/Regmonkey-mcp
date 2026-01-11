{smcl}
{* *! version 1.0.0  27jan2023}{...}
{vieweralsosee "[G-3] colorvar_options" "mansection G-3 colorvar_options"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[G-3] axis_label_options" "help axis_label_options"}{...}
{vieweralsosee "[G-4] colorstyle" "help colorstyle"}{...}
{viewerjumpto "Syntax" "colorvar_options##syntax"}{...}
{viewerjumpto "Description" "colorvar_options##description"}{...}
{viewerjumpto "Links to PDF documentation" "colorvar_options##linkspdf"}{...}
{viewerjumpto "Options" "colorvar_options##options"}{...}
{viewerjumpto "Examples" "colorvar_options##examples"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[G-3]} {it:colorvar_options} {hline 2}}Options for using levels of
a variable to control color{p_end}
{p2col:}({mansection G-3 colorvar_options:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{synoptset 27}{...}
INCLUDE help colorvar_optstbl.ihlp

{marker crule}{...}
{synopthdr:crule}
{synoptline}
{synopt :{cmd:hue}}use equally spaced {help colorstyle:hues} between
    {cmd:colorstart()} and {cmd:colorend()}; the default{p_end}
{synopt :{opt chue}}use equally spaced {help colorstyle:hues} between
{cmd:colorstart()} and {cmd:colorend()}; unlike {cmd:hue}, it uses 360 +
    {cmd:hue} of the {cmd:colorend()} if the hue of the {cmd:colorend()} is
    less than the hue of the {cmd:colorstart()}{p_end}
{synopt :{opt phue}}use the colors defined in {help pstyle}
    {cmd:p1}-{cmd:p15}; for additional plots, {cmd:colorrule(hue)} is
    used{p_end}
{synopt :{opt int:ensity}}use equally spaced {help colorstyle:intensities}
    with {cmd:colorend()} as the base; {cmd:colorstart()} is ignored{p_end}
{synopt :{opt lin:ear}}use equally spaced interpolations of the
    {help colorstyle:RGB} values between {cmd:colorstart()} and
    {cmd:colorend()}{p_end}
{synoptline}


{marker description}{...}
{title:Description}

{pstd}
{it:colorvar_options} allow you to create twoway plots in which the color of
the markers, lines, spikes, dots, or bars varies based on the values of a
numeric variable.  A simple example would be when you create a scatterplot of
{it:y} variable versus {it:x} variable and when you want different colored
markers for levels of a third numeric variable, {it:colorvar}.  Note that
{it:colorvar_options} also apply to twoway plots with multiple {it:y} and
{it:x} axes.  These options provide fine control of the number and value of the
levels formed by {it:colorvar}, as well as the colors used to represent them in
your plots.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection G-3 colorvar_optionsRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{phang}
{opt colorvar(colorvar)} specifies that the color of the markers, lines, bars,
spikes, or dots in a plot be determined by the values of {it:colorvar}, which
must be numeric.  The range of values for {it:colorvar} will be divided into
levels, formed by equally spaced values, and each level will be represented by
a different color.  The number of levels is determined by the major ticks on
the {it:z} axis.  Additionally, if {it:colorvar} contains missing values,
these missing values will form a separate category and will be included in the
graph in the color gray.

{pmore}
When {cmd:colorvar()} is specified with {cmd:colordiscrete}, {cmd:colorcuts()},
or {cmd:colorlevels()}, these options will determine the number of levels.

{pmore}
Furthermore, when {cmd:colorvar()} is specified with {cmd:colorrule()} or
{cmd:colorlist()}, these options will determine whether levels are represented
by different colors, hues, intensities, or interpolations of RGB values.

{phang}
{opt colordiscrete} treats {it:colorvar} as a discrete variable.

{phang}
{opth colorcuts:(numlist)} and {opt colorlevels(#)} determine how many levels
are created from {it:colorvar} and the values of those levels.  These two
options may not be combined.  If neither option is specified, the values used
for the major ticks on the {it:z} axis are used as cuts.

{pmore}
An alternative way of controlling the number and value of the levels is using
the standard axis-label options available through the {opt zlabel()} option;
see {manhelpi axis_label_options G-3}.  However, note that {cmd:colorcuts()}
and {cmd:colorlevels()} generate the exact number of cuts or levels you
specify, whereas  {cmd:zlabel()} generates an approximation to the number of
values specified.  Even when {cmd:colorcuts()} or {cmd:colorlevels()} is
specified, you can further control the appearance of {it:z}-axis labels using
the {cmd:zlabel()} option.

{phang2}
{opt colorcuts(numlist)} specifies the breaks for the groups to be formed by
{it:colorvar}.  The values in {it:numlist} (n_1, n_2, ..., n_k) will be sorted,
and the levels determined as follows: (-infinity,n_1], (n_1, n_2], (n_2, n_3],
..., (n_{k-1}, n_k], (n_k, infinity).  Any values below the minimum for
{it:colorvar} are ignored; if all values are below the minimum, the minimum
value will be used as the cut.

{pmore2}
When {cmd:colordiscrete} is specified with {opt colorcuts(numlist)}, then the
values in {it:numlist} will be the levels.   Any values that are not included
in these levels will be grouped with missing values and displayed in gray.

{phang2}
{opt colorlevels(#)} specifies the number of levels for {it:colorvar}.  It
creates {it:#} - 1 equally spaced cuts between the minimum and maximum of
{it:colorvar} as follows: n_1, n_2, ..., n_k, where k = {it:#} - 1.  The levels
are determined as (-infinity,n_1], (n_1, n_2], (n_2, n_3], ..., (n_{k-1}, n_k],
(n_k, infinity).

{pmore2}
When {cmd:colordiscrete} is specified with {cmd:colorlevels()}, then the
levels will be n_1, n_2, ..., n_k.  Any values that are not included in these
levels will be grouped with missing values and displayed in gray.
{cmd:colordiscrete} is rarely specified with {cmd:colorlevels()}.

{phang}
{opt colorvarminmax} is a modifier of {cmd:colorcuts()} and {cmd:colorlevels()}
and specifies that the minimum and maximum of {it:colorvar} be included in the
list of cuts.  The major ticks on the {it:z} axis will also be updated to
include the minimum and maximum values.

{phang}
{cmd:colorrule(}[{help colorvar_options##crule:{it:crule}}]
        [{cmd:%}{it:#} [{cmd:*}{it:#}]]{cmd:)},
{opth colorstart:(colorstyle:colorstyle)},
{opth colorend:(colorstyle:colorstyle)}, and
{opth colorlist:(colorstyle:colorstylelist)}
    determine the colors that are used for each level.

{phang2}
{cmd:colorrule(}[{it:crule}] [{cmd:%}{it:#} [{cmd:*}{it:#}]]{cmd:)}
specifies the rule used to set the colors for each level.  {it:crule} may
be {cmd:hue}, {cmd:chue}, {cmd:phue}, {cmd:intensity}, or {cmd:linear}.  The
default is {cmd:colorrule(hue)}.  {it:crule} can be modified with opacity
({cmd:%}{it:#}) and intensity ({cmd:*}{it:#}).  For example,
{cmd:colorrule(hue %40 *2)} means equally spaced hues will be used to
represent each level of {it:colorvar}; {cmd:*2} means the intensity of the
colors will be darker, and {cmd:%40} sets the opacity to 40%.  See
{manhelpi colorstyle G-4} for more information on opacity and intensity.

{phang2}
{opt colorstart(colorstyle)} specifies the starting color for the rule.  See
{manhelpi colorstyle G-4}.

{phang2}
{opt colorend(colorstyle)} specifies the ending color for the rule.  See
{manhelpi colorstyle G-4}.

{phang2}
{opt colorlist(colorstylelist)} specifies a list of {it:colorstyle}s for the
levels.  If RGB, CMYK, HSV, or intensity-adjusted (for example, {cmd:red*.3})
colorstyle is specified, it should be placed in quotes.  Examples of valid
{cmd:colorlist()} specifications include {cmd:colorlist(red green magenta)}
and {cmd:colorlist(red "55 132 22" ".3 .9 .3 hsv" blue)}.

{phang}
{opt colorfillonly} specifies that the color for dots, bars, and markers based
on {it:colorvar} not affect the outline color.  The outline color will be
determined by the corresponding plot options, such as {cmd:mlcolor()} and
{cmd:mlstyle()} for {helpb graph twoway scatter}.

{pmore}
By default, {opt colorvar(colorvar)} specifies both the fill and outline color
for the dots, bars, and markers.

{phang}
{opt colorformissing(colorstyle)} specifies the color to be used for the level
of missing values.  See {manhelpi colorstyle G-4}.  By default, the color gray
is used to represent missing values.

{phang}
{opt colorkeysrange} draws keys in the legend as ranged bars, similar to a
contour plot.

{phang}
{opt coloruseplegend} specifies that keys for {it:colorvar} be placed in a
contour-line plot legend (see {helpb plegend_option:plegend()}), instead of
the default contour plot legend (see {helpb clegend_options:clegend()}).  You
must specify {cmd:colordiscrete} with {cmd:coloruseplegend}.


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse nhanes2l}

{pstd}Create a scatterplot to show how systolic blood pressure varies with
weight, using different color markers for different age groups; values
of {cmd:age} are automatically grouped into levels{p_end}
{phang2}{cmd:. scatter bpsystol weight, colorvar(age)}

{pstd}Same as above, but assign a color to each unique value of discrete
variable {cmd:agegrp}{p_end}
{phang2}{cmd:. scatter bpsystol weight, colorvar(agegrp) colordiscrete}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse lbw}

{pstd}Create a scatterplot to show how infant birthweights vary with the
mother's age, using different color markers for each subset of the mother's
weight{p_end}
{phang2}{cmd:. scatter bwt age, colorvar(lwt)}

{pstd}Same as above, but specify cutpoints from 90 to 250, with increments of
30{p_end}
{phang2}{cmd:. scatter bwt age, colorvar(lwt) colorcuts(90(30)250)}

{pstd}Instead of specifying cutpoints, specify six levels{p_end}
{phang2}{cmd:. scatter bwt age, colorvar(lwt) colorlevels(6)}

{pstd}Same as above, but format the {it:z}-axis labels with no decimal
places{p_end}
{phang2}{cmd:. scatter bwt age, colorvar(lwt) colorlevels(6)}
           {cmd:zlabel(, format(%6.0f))}{p_end}

    {hline}
