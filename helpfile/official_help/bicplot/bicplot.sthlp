{smcl}
{* *! version 1.0.2  26apr2022}{...}
{viewerdialog bicplot "dialog bicplot"}{...}
{vieweralsosee "[LASSO] bicplot" "mansection LASSO bicplot"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[LASSO] lasso inference postestimation" "help lasso inference postestimation"}{...}
{vieweralsosee "[LASSO] lasso postestimation" "help lasso postestimation"}{...}
{vieweralsosee "[CAUSAL] telasso postestimation" "help telasso postestimation"}{...}
{viewerjumpto "Syntax" "bicplot##syntax"}{...}
{viewerjumpto "Menu" "bicplot##menu"}{...}
{viewerjumpto "Description" "bicplot##description"}{...}
{viewerjumpto "Links to PDF documentation" "bicplot##linkspdf"}{...}
{viewerjumpto "Options" "bicplot##options"}{...}
{viewerjumpto "Examples" "bicplot##examples"}{...}
{p2colset 1 20 22 2}{...}
{p2col:{bf:[LASSO] bicplot} {hline 2}}Plot Bayesian information criterion
function after lasso{p_end}
{p2col:}({mansection LASSO bicplot:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{pstd}
After {cmd:lasso}, {cmd:sqrtlasso}, and {cmd:elasticnet}

{p 8 16 2}
{cmd:bicplot}
[{cmd:,} {help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:ds} and {cmd:po} commands

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:xpo} commands without {cmd:resample}

{p 8 16 2}
{cmd:bicplot,}  {opth for:(bicplot##varspec:varspec)}
{opt xfold(#)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:xpo} commands with {cmd:resample}

{p 8 16 2}
{cmd:bicplot,}  {opth for:(bicplot##varspec:varspec)}
{opt xfold(#)} {opt resample(#)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:telasso} for the outcome variable

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
{opt tlevel(#)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:telasso} for the treatment variable

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:telasso} for the outcome variable with cross-fitting but without
{cmd:resample}

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
{opt tlevel(#)} {opt xfold(#)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:telasso} for the treatment variable with cross-fitting but without
{cmd:resample}

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
{opt xfold(#)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:telasso} for the outcome variable with cross-fitting and
{cmd:resample}

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
{opt tlevel(#)} {opt xfold(#)} {opt resample(#)}
[{help bicplot##bicplot_options:{it:options}}]


{pstd}
After {cmd:telasso} for the treatment variable with cross-fitting and
{cmd:resample}

{p 8 16 2}
{cmd:bicplot,} {opth for:(bicplot##varspec:varspec)}
{opt xfold(#)} {opt resample(#)}
[{help bicplot##bicplot_options:{it:options}}]


{marker varspec}{...}
{phang}
{it:varspec} is {varname}, except after {cmd:poivregress}
and {cmd:xpoivregress}, when it is either {it:varname} or 
{mansection LASSO lassoinfoRemarksandexamplespred_varname:{bf:pred(}{it:varname}{bf:)}}.


{marker bicplot_options}{...}
{synoptset 35 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{opth xunits:(bicplot##xunitspec:x_unit_spec)}}{it:x}-axis units (scale); default is {cmd:xunits(rlnlambda)}, where {cmd:rlnlambda} denotes lambda on a reverse logarithmic scale{p_end}
{synopt :{opt minmax}}add labels for the minimum and maximum {it:x}-axis units{p_end}
INCLUDE help for_short
{synopt :{opt alpha(#)}}graph BIC function for alpha = {it:#}; default is the selected value alpha*; allowed after {cmd:elasticnet} only{p_end}
{synopt :{opth lineopts:(cline_options)}}affect rendition of the plotted lines{p_end}

{syntab:Reference lines}
{synopt :{opth biclineop:ts(bicplot##xlineopts:xline_options)}}affect rendition of reference line identifying the minimum of the BIC function or other stopping rule{p_end}
{synopt :{opt nobicline}}suppress reference line identifying the minimum of the BIC function or other stopping rule{p_end}
{synopt :{opth lslineop:ts(bicplot##xlineopts:xline_options)}}affect rendition of reference line identifying the value selected using {cmd:lassoselect}{p_end}
{synopt :{opt nolsline}}suppress reference line identifying the value selected using {opt lassoselect}{p_end}
{synopt :{opth rlabelop:ts(bicplot##rlabelopts:r_label_opts)}}change look of labels for reference line{p_end}

{syntab:Data}
{synopt :{cmd:data(}{it:{help filename}}[{cmd:,} {cmd:replace}]{cmd:)}}save plot data to {it:filename}{p_end}

{syntab:Y axis, X axis, Titles, Legend, Overall}
{synopt :{it:twoway_options}}any options other than {opt by()} documented in {manhelpi twoway_options G-3}{p_end}
{synoptline}
INCLUDE help for_footnote

{marker xunitspec}{...}
{synoptset 35}{...}
{synopthdr:x_unit_spec}
{synoptline}
{synopt :{opt rlnlam:bda}}lambda on a reverse logarithmic scale; the default{p_end}
{synopt :{opt lnlam:bda}}lambda on a logarithmic scale{p_end}
{synopt :{opt l1norm}}ell_1-norm of standardized coefficient vector{p_end}
{synopt :{opt l1normraw}}ell_1-norm of unstandardized coefficient vector{p_end}
{synoptline}

{marker xlineopts}{...}
{synopthdr:xline_options}
{synoptline}
{synopt :{opth sty:le(addedlinestyle:addedlinestyle)}}overall style of added line{p_end}
{synopt :[{bf:{ul:no}}]{opt ex:tend}}[do not] extend line through plot region's margins{p_end}
{synopt :{opth lstyl:e(linestyle:linestyle)}}overall style of line{p_end}
{synopt :{opth lp:attern(linepatternstyle:linepatternstyle)}}line pattern (solid, dashed, etc.){p_end}
{synopt :{opth lw:idth(linewidthstyle:linewidthstyle)}}thickness of line{p_end}
{synopt :{opth lc:olor(colorstyle:colorstyle)}}color and opacity of line{p_end}
{synoptline}

{marker rlabelopts}{...}
{synopthdr:r_label_opts}
{synoptline}
{synopt :{opth labgap:(size:size)}}margin between tick and label{p_end}
{synopt :{opth labsty:le(textstyle:textstyle)}}overall style of label{p_end}
{synopt :{opth labs:ize(textsizestyle:textsizestyle)}}size of label{p_end}
{synopt :{opth labc:olor(colorstyle:colorstyle)}}color and opacity of label{p_end}
{synoptline}
{p2colreset}{...}


{marker menu}{...}
{title:Menu}

{phang}
{bf:Statistics > Postestimation}


{marker description}{...}
{title:Description}

{pstd}
{cmd:bicplot} graphs the Bayesian information criterion (BIC) function after
a lasso fit.

{pstd}
{cmd:bicplot} can be used after {cmd:lasso}, {cmd:elasticnet},
{cmd:sqrtlasso}, {cmd:telasso}, or any of the lasso inference commands.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection LASSO bicplotQuickstart:Quick start}

        {mansection LASSO bicplotRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker options}{...}
{title:Options}

{dlgtab:Main}

{phang}
{opt xunits(x_unit_spec)} specifies the {it:x}-axis units used for graphing the
BIC function.  The following {it:x_unit_spec}s are available:

{phang2}
{opt rlnlambda} specifies {it:x}-axis units lambda on a reverse logarithmic
scale.  This is the default.

{phang2}
{opt lnlambda} specifies {it:x}-axis units lambda on a logarithmic scale.

{phang2}
{opt l1norm} specifies {it:x}-axis units ell_1-norm of the standardized
coefficient vector.

{phang2}
{opt l1normraw} specifies {it:x}-axis units ell_1-norm of the unstandardized
coefficient vector.

{phang}
{opt minmax} adds labels for the minimum and maximum {it:x}-axis units to the
graph of the BIC function.

{phang}
{opt for(varspec)} specifies a particular lasso after {cmd:telasso} or a
{cmd:ds}, {cmd:po}, or {cmd:xpo} estimation command fit using the option
{cmd:selection(bic)}.  For all commands except {cmd:poivregress} and
{cmd:xpoivregress}, {it:varspec} is always {varname}; it is either
{it:depvar}, the dependent variable, or one of {it:varsofinterest} for which
inference is done.

{pmore} 
For {cmd:poivregress} and {cmd:xpoivregress}, {it:varspec} is either
{it:varname} or {opt pred(varname)}.  The lasso for {it:depvar} is specified
with its {it:varname}.  For the endogenous variable {it:varname}, there are two
lassos, which can be identified by {it:varname} and {opt pred(varname)}.  The
exogenous variables of interest each have only one lasso, and it is specified
by {opt pred(varname)}.

{pmore} 
This option is required after {cmd:ds}, {cmd:po}, and {cmd:xpo} commands.

{phang}
{opt xfold(#)} specifies a particular lasso after an {cmd:xpo} estimation
command.  For each variable to be fit with a lasso, K lassos are done, one for
each cross-fit fold, where K is the number of folds.  This option specifies
which fold, where {it:#} = 1, 2, ..., K.  {opt xfold(#)} is required after an
{cmd:xpo} command.

{phang}
{opt resample(#)} specifies a particular lasso after an {cmd:xpo} estimation
command fit using the option {opt resample(#)}.  For each variable to be fit
with a lasso, R x K lassos are done, where R is the number of resamples and K
is the number of cross-fitting folds.  This option specifies which resample,
where {it:#} = 1, 2, ..., R.  {opt resample(#)}, along with {opt xfold(#)}, is
required after an {cmd:xpo} command with resampling.

{phang}
{opt tlevel(#)} specifies the lasso for the outcome variable at the
specified treatment level after {opt telasso}.  This option is required to
refer to the outcome model after {opt telasso}.

{phang}
{opt alpha(#)} graphs the BIC function for alpha = {it:#}.  The default is
{opt alpha(alpha*)}, where alpha* is the selected alpha.  {opt alpha(#)} may
only be specified after {cmd:elasticnet}.

{phang}
{opt lineopts(cline_options)} affects the rendition of the plotted line.  See
{manhelpi cline_options G-3}.

{dlgtab:Reference lines}

{phang}
{opt biclineopts(xline_options)} affects the rendition of the reference line
identifying the minimum BIC value, the value selected when the stopping
tolerance is reached, or the grid-minimum value.

{pmore}
{it:xline_options} are the following:
{opt style(addedlinestyle)},
{opt noextend},
{opt lstyle(linestyle)},
{opt lpattern(linepatternstyle)},
{opt lwidth(linewidthstyle)},
and
{opt lcolor(colorstyle)}.
They specify how the reference line identifying the
minimum BIC value is presented.
See 
{manhelpi addedlinestyle G-4},
{manhelpi linestyle G-4},
{manhelpi linepatternstyle G-4},
{manhelpi linewidthstyle G-4}, 
and 
{manhelpi colorstyle G-4}.

{phang}
{opt nobicline} suppresses the reference line identifying the minimum BIC
value, the value selected when either the stopping tolerance or the
grid-minimum value is reached.

{phang}
{opt lslineopts(xline_options)} affects the rendition of the reference line
identifying the value selected using {cmd:lassoselect}.

{pmore}
{it:xline_options} are the following:
{opt style(addedlinestyle)}, 
{opt noextend}, 
{opt lstyle(linestyle)}, 
{opt lpattern(linepatternstyle)}, 
{opt lwidth(linewidthstyle)}, 
and 
{opt lcolor(colorstyle)}.
They specify how the reference line identifying the
value selected using {opt lassoselect} is presented.
See 
{manhelpi addedlinestyle G-4},
{manhelpi linestyle G-4},
{manhelpi linepatternstyle G-4},
{manhelpi linewidthstyle G-4}, 
and 
{manhelpi colorstyle G-4}.

{phang}
{opt nolsline} suppresses the reference line identifying the value selected 
using {cmd:lassoselect}.

{phang}
{opt rlabelopts(r_label_opts)} changes the look of labels for the
reference line.  The label options {opt labgap(relativesize)}, 
{opt labstyle(textstyle)}, 
{opt labsize(textsizestyle)}, and
{opt labcolor(colorstyle)} 
specify details about how the labels are presented.  See {manhelpi size G-4},
{manhelpi textstyle G-4}, {manhelpi textsizestyle G-4}, and
{manhelpi colorstyle G-4}.

{dlgtab:Data}

{phang}
{cmd:data(}{it:{help filename}} [{cmd:, replace}]{cmd:)} saves the plot data to
a Stata data file.

{dlgtab:Y axis, X axis, Titles, Legend, Overall}

{phang}
{it:twoway_options} are any of the options documented in
{manhelpi twoway_options G-3}, excluding {cmd:by()}.  These include options for
titling the graph (see {manhelpi title_options G-3}) and options for saving the
graph to disk (see {manhelpi saving_option G-3}).


{marker examples}{...}
{title:Examples}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse fakesurvey_vl}{p_end}
{phang2}{cmd:. vl rebuild}{p_end}
{phang2}{cmd:. lasso linear q104 ($idemographics) $ifactors $vlcontinuous,}
               {cmd:selection(bic) rseed(1234)}

{pstd}Plot the BIC function{p_end}
{phang2}{cmd:. bicplot}{p_end}

    {hline}
{pstd}Setup{p_end}
{phang2}{cmd:. webuse lung, clear}{p_end}
{phang2}{cmd:. vl set}{p_end}
{phang2}{cmd:. vl create cvars = vlcontinuous - (fev1p)}{p_end}
{phang2}{cmd:. vl create fvars = vlcategorical - (transtype)}{p_end}
{phang2}{cmd:. vl sub allvars = c.cvars i.fvars c.cvars#i.fvars}{p_end}
{phang2}{cmd:. telasso (fev1p $allvars) (transtype $allvars), selection(bic)}

{pstd}Plot the BIC function for the outcome {cmd:fev1p} when treatment
{cmd:transtype} is 1{p_end}
{phang2}{cmd:. bicplot, for(fev1p) tlevel(1)}{p_end}

    {hline}
