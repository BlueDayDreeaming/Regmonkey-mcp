{smcl}
{* *! version 1.3.1  03mar2023}{...}
{viewerdialog histogram "dialog histogram"}{...}
{vieweralsosee "[R] histogram" "mansection R histogram"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[G-2] graph twoway histogram" "help twoway_histogram"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] kdensity" "help kdensity"}{...}
{vieweralsosee "[R] spikeplot" "help spikeplot"}{...}
{viewerjumpto "Syntax" "histogram##syntax"}{...}
{viewerjumpto "Menu" "histogram##menu"}{...}
{viewerjumpto "Description" "histogram##description"}{...}
{viewerjumpto "Links to PDF documentation" "histogram##linkspdf"}{...}
{viewerjumpto "Options for use in the continuous case" "histogram##options_continuous"}{...}
{viewerjumpto "Options for use in the discrete case" "histogram##options_discrete"}{...}
{viewerjumpto "Options for use in the continuous and discrete cases" "histogram##options_both"}{...}
{viewerjumpto "Examples" "histogram##examples"}{...}
{viewerjumpto "Reference" "histogram##reference"}{...}
{p2colset 1 18 20 2}{...}
{p2col:{bf:[R] histogram} {hline 2}}Histograms for continuous and categorical variables
{p_end}
{p2col:}({mansection R histogram:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 18 2}
{opt histogram}
{varname}
{ifin}
[{it:{help histogram##weight:weight}}]
[{cmd:,}
[{it:{help histogram##continuous_opts:continuous_opts}} {c |}
{it:{help histogram##discrete_opts:discrete_opts}}] {it:{help histogram##options:options}}]

{synoptset 34 tabbed}{...}
{marker continuous_opts}{...}
{synopthdr :continuous_opts}
{synoptline}
{syntab:Main}
{synopt :{opt bins(#)}}set number of bins to {it:#}{p_end}
{synopt :{opt w:idth(#)}}set width of bins to {it:#}{p_end}
{synopt :{opt start(#)}}set lower limit of first bin to {it:#}{p_end}
{synoptline}
{p2colreset}{...}

{synoptset 34 tabbed}{...}
{marker discrete_opts}{...}
{synopthdr :discrete_opts}
{synoptline}
{syntab:Main}
{synopt :{opt d:iscrete}}specify that data are discrete{p_end}
{synopt :{opt w:idth(#)}}set width of bins to {it:#}{p_end}
{synopt :{opt start(#)}}set theoretical minimum value to {it:#}{p_end}
{synoptline}
{p2colreset}{...}

{synoptset 34 tabbed}{...}
{marker options}{...}
{synopthdr}
{synoptline}
{syntab :Main}
{synopt :{opt den:sity}}draw as density; the default{p_end}
{synopt :{opt frac:tion}}draw as fractions{p_end}
{synopt :{opt freq:uency}}draw as frequencies{p_end}
{synopt :{opt percent}}draw as percentages{p_end}
{synopt :{it:{help twoway bar:bar_options}}}rendition of bars{p_end}
{synopt :{opt binrescale}}recalculate bin sizes when {cmd:by()} is specified{p_end}
{synopt :{opt addl:abels}}add height labels to bars{p_end}
{synopt :{opth addlabop:ts(marker_label_options)}}affect rendition of labels{p_end}

{syntab :Density plots}
{synopt :{opt norm:al}}add a normal density to the graph{p_end}
{synopt :{opth normop:ts(line_options)}}affect rendition of normal
density{p_end}
{synopt :{opt kden:sity}}add a kernel density estimate to the graph{p_end}
{synopt :{opth kdenop:ts(kdensity:kdensity_options)}}affect rendition of kernel density{p_end}


{syntab :Add plots}
{synopt :{opth "addplot(addplot_option:plot)"}}add other plots to the histogram

{syntab :Y axis, X axis, Titles, Legend, Overall, By}
{synopt :{it:twoway_options}}any options documented in 
      {manhelpi twoway_options G-3}{p_end}
{synoptline}
{p2colreset}{...}
{marker weight}{...}
{p 4 6 2}{cmd:fweight}s are allowed; see {help weight}.


{marker menu}{...}
{title:Menu}

{phang}
{bf:Graphics > Histogram}


{marker description}{...}
{title:Description}

{pstd}
{cmd:histogram} draws histograms of {varname}, which is assumed to be the name
of a continuous variable unless the {opt discrete} option is specified.

{pstd}
{cmd:hist} is a synonym for {cmd:histogram}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R histogramQuickstart:Quick start}

        {mansection R histogramRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options_continuous}{...}
{title:Options for use in the continuous case}

{dlgtab:Main}

{phang}
{opt bins(#)} and {opt width(#)} are alternatives.  They specify how the data
are to be aggregated into bins: {opt bins()} by specifying the number of bins
(from which the width can be derived) and {opt width()} by specifying the bin
width (from which the number of bins can be derived).

{pmore}
If neither option is specified, results are the same as if {opt bins(k)}
had been specified, where

{phang3}
{it:k} = min{c -(}sqrt({it:N}), 10*ln({it:N})/ln(10){c )-}

{pmore}
    and where {it:N} is the (weighted) number of observations.

{phang}
{opt start(#)} specifies the theoretical minimum of {varname}.  The default
is {opt start(m)}, where {it:m} is the observed minimum value of {it:varname}.

{pmore}
Specify {opt start()} when you are concerned about sparse data, for instance,
if you know that {it:varname} can have a value of 0, but you are concerned
that 0 may not be observed.

{pmore}
{opt start(#)}, if specified, must be less than or equal to {it:m}, or else an
error will be issued.


{marker options_discrete}{...}
{title:Options for use in the discrete case}

{dlgtab:Main}

{phang}
{opt discrete} specifies that {varname} is discrete and that you want each
unique value of {it:varname} to have its own bin (bar of histogram).

{phang}
{opt width(#)} is rarely specified in the discrete case; it specifies the
width of the bins.  The default is {opt width(d)}, where {it:d} is the
observed minimum difference between the unique values of {it:varname}.

{pmore} 
Specify {opt width()} if you are concerned that your data are sparse.
For example, in theory {it:varname} could take on the values, say, 1, 2, 3,
..., 9, but because of the sparseness, perhaps only the values 2, 4, 7, and 8
are observed.  Here the default width calculation would produce
{cmd:width(2)}, and you would want to specify {cmd:width(1)}.

{phang}
{opt start(#)} is also rarely specified in the discrete case; it specifies the
theoretical minimum value of {varname}.  The default is {opt start(m)},
where {it:m} is the observed minimum value.

{pmore}
As with {opt width()}, specify {opt start(#)} if you are concerned that
your data are sparse.  In the previous example, you might also want to specify
{cmd:start(1)}.  {opt start()} does nothing more than add white
space to the left side of the graph.

{pmore}
The value of {it:#} in {opt start()} must be less than or equal to {it:m}, or
an error will be issued.


{marker options_both}{...}
{title:Options for use in the continuous and discrete cases}

{dlgtab:Main}

{phang}
{opt density},
{opt fraction},
{opt frequency}, and
{opt percent} specify whether you want the histogram scaled to density units,
fractional units, frequencies, or percentages.  {opt density} is the default.

{pmore}
{opt density} scales the height of the bars so that the sum of their areas
equals 1.

{pmore}
{opt fraction} scales the height of the bars so that the sum of their heights
equals 1.

{pmore}
{opt frequency} scales the height of the bars so that each bar's
height is equal to the number of observations in the category.  Thus the sum
of the heights is equal to the total number of observations.

{pmore}
{opt percent} scales the height of the bars so that the sum of their heights
equals 100.

{phang}
{it:bar_options} are any of the options allowed by {cmd:graph} {cmd:twoway}
{cmd:bar}; see {manhelp twoway_bar G-2:graph twoway bar}.

{pmore}
One of the most useful {it:bar_options} is {opt barwidth(#)}, which specifies
the width of the bars in {varname} units.  By default, {cmd:histogram} draws
the bars so that adjacent bars just touch.  If you want gaps between the bars,
do not specify {cmd:histogram}'s {opt width()} option -- which would
change how the histogram is calculated -- but specify the {it:bar_option}
{opt barwidth()} or the {cmd:histogram} option {opt gap}, both of which affect
only how the bar is rendered.

{pmore}
The {it:bar_option} {opt horizontal} cannot be used with the {cmd:addlabels}
option.

{phang}
{opt binrescale} specifies that bin size and plot range be recalculated for
each group when {cmd:by()} is specified.  If {cmd:normal} is specified, the
mean and standard deviation of each overlaid normal density plot are
recalculated in each group.  Similarly, if {cmd:kdensity} is specified, the
scaling of the overlaid kernel density plot is recalculated in each group.

{phang}
{opt addlabels} specifies that the top of each bar be labeled with the
density, fraction, or frequency, as determined by the {opt density}, 
{opt fraction}, and {opt frequency} options.

{phang}
{opt addlabopts(marker_label_options)} specifies how to render the labels atop
the bars.  See {manhelpi marker_label_options G-3}.  Do not specify the
{it:marker_label_option} {opt mlabel(varname)}, which specifies the variable
to be used; this is specified for you by {cmd:histogram}.

{pmore}
{opt addlabopts()} will accept more options than those documented in 
{manhelpi marker_label_options G-3}.  All options allowed by
{cmd:twoway scatter} are also allowed by {opt addlabopts()}; see
{manhelp scatter G-2:graph twoway scatter}.  One
particularly useful option is {opt yvarformat()}; see
{manhelpi advanced_options G-3}.

{dlgtab:Density plots}

{phang}
{opt normal} specifies that the histogram be overlaid with an appropriately
scaled normal density.  The normal will have the same mean and standard
deviation as the data.

{phang}
{opt normopts(line_options)}
    specifies details about the rendition of the normal curve, such as
    the color and style of line used.  See
    {manhelp twoway_line G-2:graph twoway line}.

{phang}
{opt kdensity} specifies that the histogram be overlaid with an
appropriately scaled kernel density estimate of the density.  By default, the
estimate will be produced using the Epanechnikov kernel with an "optimal"
half-width.  This default corresponds to the default of {opt kdensity}; see
{manhelp kdensity R}.  How the estimate is produced can be controlled using
the {opt kdenopts()} option described below.

{phang}
{opt kdenopts(kdensity_options)} specifies details about how the
kernel density estimate is to be produced along with details about the
rendition of the resulting curve, such as the color and style of line used.
The kernel density estimate is described in
{helpb twoway kdensity:[G-2] graph twoway kdensity}.  As an
example, if you wanted to produce kernel density estimates by using the Gaussian
kernel with optimal half-width, you would specify {cmd:kdenopts(gauss)} and if
you also wanted a half-width of 5, you would specify
{cmd:kdenopts(gauss width(5))}.

{dlgtab:Add plots}

{phang}
{opt addplot(plot)} allows adding more {opt graph} {opt twoway} plots to
the graph; see {manhelpi addplot_option G-3}.

{dlgtab:Y axis, X axis, Titles, Legend, Overall, By}

{phang}
{it:twoway_options} are any of the options documented in 
{manhelpi twoway_options G-3}.  This includes, most importantly, options for
titling the graph (see {manhelpi title_options G-3}), options for saving the
graph to disk (see {manhelpi saving_option G-3}), and the {opt by()} option,
which will allow you to simultaneously graph histograms for different subsets
of the data (see {manhelpi by_option G-3}).


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. sysuse sp500}

{pstd}Create a histogram of {cmd:volume}{p_end}
{phang2}{cmd:. histogram volume}

{pstd}Same as above, but add a normal density curve{p_end}
{phang2}{cmd:. histogram volume, normal}

{pstd}Same as above, but also add a kernel density estimate{p_end}
{phang2}{cmd:. histogram volume, normal kdensity}

    {hline}

{pstd}Setup{p_end}
{phang2}{cmd:. sysuse auto}

{pstd} Create a histogram with a bin for each of the 21 unique values{p_end}
{phang2}{cmd:. histogram mpg, discrete}

{pstd}Same as above, but show frequencies on the {it:y} axis, 
add a report of frequencies above the bars, and label the
values 12, 14, ..., 42 on the {it:x} axis{p_end}
{phang2}{cmd:. histogram mpg, discrete freq addlabels xlabel(12(2)42)}

    {hline}

{marker remarks5}{...}
{title:Video example}

{phang}
{browse "http://www.youtube.com/watch?v=nPqNZVToGx8":Histograms in Stata}


{marker reference}{...}
{title:Reference}

{marker P2011}{...}
{phang}
Pollock, P. H. III.  2011.
{browse "http://www.stata.com/bookstore/scpa.html":{it:A Stata Companion to Political Analysis}}. 2nd ed.
Washington, DC: CQ Press.
{p_end}
