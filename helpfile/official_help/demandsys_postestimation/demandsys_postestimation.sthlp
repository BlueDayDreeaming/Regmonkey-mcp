{smcl}
{* *! version 1.0.0  03feb2023}{...}
{viewerdialog predict "dialog demandsys_p"}{...}
{viewerdialog estat "dialog demandsys_estat"}{...}
{vieweralsosee "[R] demandsys postestimation" "mansection R demandsyspostestimation"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[R] demandsys" "help demandsys"}{...}
{viewerjumpto "Postestimation commands" "demandsys postestimation##description"}{...}
{viewerjumpto "Links to PDF documentation" "demandsys_postestimation##linkspdf"}{...}
{viewerjumpto "predict" "demandsys postestimation##syntax_predict"}{...}
{viewerjumpto "margins" "demandsys postestimation##syntax_margins"}{...}
{viewerjumpto "estat" "demandsys postestimation##syntax_estat"}{...}
{viewerjumpto "Examples" "demandsys postestimation##examples"}{...}
{p2colset 1 33 35 2}{...}
{p2col:{bf:[R] demandsys postestimation} {hline 2}}Postestimation tools for
demandsys{p_end}
{p2col:}({mansection R demandsyspostestimation:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Postestimation commands}

{pstd}
The following postestimation commands are of special interest after 
{cmd:demandsys}:

{synoptset 18}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
{synopt :{helpb demandsys_postestimation##estat:estat elasticities}}price and expenditure elasticities{p_end}
{synopt :{helpb demandsys_postestimation##estat:estat parameters}}estimated parameter vectors and matrices{p_end}
{synoptline}

{pstd}
The following standard postestimation commands are also available:

{synoptset 18}{...}
{p2coldent :Command}Description{p_end}
{synoptline}
INCLUDE help post_estatic
INCLUDE help post_estatsum
INCLUDE help post_estatvce
INCLUDE help post_estimates
INCLUDE help post_lincom
INCLUDE help post_lrtest
{synopt :{helpb demandsys_postestimation##margins:margins}}marginal means,
		predictive margins, marginal
                effects, and average marginal effects{p_end}
INCLUDE help post_marginsplot
INCLUDE help post_nlcom
{synopt :{helpb demandsys postestimation##predict:predict}}{findalias p_demandsys}{p_end}
INCLUDE help post_predictnl
INCLUDE help post_test
INCLUDE help post_testnl
{synoptline}
{p2colreset}{...}


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection R demandsyspostestimationRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker syntax_predict}{...}
{marker predict}{...}
{title:Syntax for predict}

{p 8 16 2}
{cmd:predict} 
{dtype} 
{newvar} 
{ifin}
[{cmd:,} {it:statistic} {it:options}]

{synoptset 23 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{syntab:Main}
{synopt :{opt sh:ares}}predicted shares; the default{p_end}
{synopt :{opt qu:antities}}predicted quantities{p_end}
{synopt :{opt res:iduals}}residuals{p_end}
{synopt :{opt iuf}}indirect utility function{p_end}
{synopt :{opt ef}}expenditure function{p_end}
{synoptline}

{synoptset 23 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Main}
{synopt :{cmdab:eq:uation(#}{it:eqno}{cmd:)}}display only specified goods; available only with {cmd:shares}, {cmd:quantities}, and {cmd:residuals}{p_end}
{synopt :{opth prices:(varlist:varlist_p)}}specify set of counterfactual price variables{p_end}
{synopt :{opth expend:itures(varname)}}specify a counterfactual total expenditure variable{p_end}
{synopt :{opth util:ities(varname)}}specify the variable containing the utilities at which to compute the expenditure function; available only with and required with {cmd:ef}{p_end}
{synopt :{opth demog:raphics(varlist)}}specify a set of counterfactual demographic variables{p_end}
{synoptline}


INCLUDE help menu_predict


{marker des_predict}{...}
{title:Description for predict}

{pstd}
{cmd:predict} creates a new variable containing statistics such as
predicted shares and residuals based on the {cmd:demandsys}
estimation results currently active.


{marker options_predict}{...}
{title:Options for predict}

{dlgtab:Main}

{phang}
{opt shares}, the default, calculates the predicted shares.

{phang}
{opt quantities} calculates the predicted quantities given actual 
prices, actual expenditures, and predicted shares.

{phang}
{opt residuals} calculates the residuals.

{phang}
{opt iuf} calculates the indirect utility function v(p,m).

{phang}
{opt ef} calculates the expenditure function e(p,u).  You must also specify
option {cmd:utilities()} with this option.  This option is not available after
translog and generalized translog models.

{phang}
{cmd:equation(#}{it:eqno}{cmd:)} specifies to which good you are referring.
{cmd:equation(#1)} would mean the calculation is to be made for the first
good, {cmd:equation(#2)} would mean the second, and so on.  If you do not
specify {cmd:equation()}, results are the same as if you specified
{cmd:equation(#1)}.

{phang}
{opth prices:(varlist:varlist_p)} specifies a set of counterfactual price
variables at which to compute the requested statistic.  You must specify {it:G}
variables, where {it:G} is the number of goods in the demand system.  By
default, {cmd:predict} uses the same price variables that were used to fit the
demand system.  This option aids in the computation of welfare and other policy
measures by allowing you to contrast predicted values at different price
levels.

{phang}
{opth expenditures:(varname)} specifies a counterfactual total expenditure
variable at which to compute the requested statistic.  By default,
{cmd:predict} uses the same expenditure variable that was used to fit the
demand system.  This option aids in the computation of welfare and other
policy measures by allowing you to contrast predicted values at different
expenditure levels.

{phang}
{opth utilities:(varname)} specifies the variable containing the utilities at
which the expenditure function is to be computed.  Almost surely, {it:varname}
is a variable that was created by calling {cmd:predict} ...{cmd:, iuf} ....
This option aids in the computation of welfare and other policy measures by
allowing you to contrast predicted values at different price levels.

{phang}
{opth demographics:(varlist)} specifies a set of counterfactual demographic
variables at which to compute the requested statistic.  If you specified {it:D}
demographic variables at estimation, then you must specify precisely {it:D}
variables here.  By default, predict uses the same demographic variables (if
any) that were used to fit the demand system.


{marker syntax_margins}{...}
{marker margins}{...}
{title:Syntax for margins}

{p 8 16 2}
{cmd:margins}
[{cmd:,} {it:{help margins##syntax:options}}] 

{p 8 16 2}
{cmd:margins}{cmd:,} 
{opt pr:edict(statistic ...)}
[{it:{help margins##syntax:options}}] 

{synoptset 17 tabbed}{...}
{synopthdr:statistic}
{synoptline}
{synopt :{opt sh:ares}}predicted shares; the default{p_end}
{synopt :{opt qu:antities}}predicted quantities{p_end}
{synopt :{opt res:iduals}}residuals{p_end}
{synopt :{opt iuf}}indirect utility function{p_end}
{p2coldent:* {opt ef}}expenditure function{p_end}
{synoptline}
{p 4 6 2}
* You must specify the {cmd:predict} option {cmd:utilities()} with statistic
{cmd:ef}.

INCLUDE help notes_margins


INCLUDE help menu_margins


{marker des_margins}{...}
{title:Description for margins}

{pstd}
{cmd:margins} estimates margins for the predicted share of the first good.


{marker estat}{...}
{marker syntax_estat}{...}
{title:Syntax for estat}

{pstd}
Compute price and expenditure elasticities

{p 8 16 2}
{cmd:estat elasticities}
{ifin}{cmd:,}
{c -(}{opt exp:enditure} {c |} 
      {opt comp:ensated} {c |}
      {opt uncomp:ensated}{c )-}
[[{opt atmeans} {c |} {opt at(atspec)}]
  {opt generate(stub)}]


{pstd}
Report estimated parameter vectors and matrices

{p 8 16 2}
{cmd:estat parameters}


{marker description_estat}{...}
{title:Description for estat}

{pstd}
{cmd:estat elasticities} computes expenditure and price elasticities after
fitting a demand system using {cmd:demandsys}.  Elasticities are calculated
at the price and expenditure levels in the data.  However, you may compute
elasticities at the means of prices and expenditures or use other
counterfactual prices or expenditures.

{pstd}
{cmd:estat parameters} returns the estimated parameter vectors and matrices
based on the currently active {cmd:demandsys} estimation results.  Results are
stored in {cmd:r()} and vary depending on the demand model fitted.  See
{findalias frresult}.


INCLUDE help menu_estat


{marker options_estat_elasticities}{...}
{title:Options for estat elasticities}

{dlgtab:Main}

{phang}
{opt expenditure}, {opt compensated}, and {opt uncompensated} indicate the type
of elasticities to be reported.  You must specify one of these.

{phang2}
{opt expenditure} requests that the {it:G} expenditure elasticities be
calculated, where {it:G} is the number of goods in the system.

{phang2}
{opt compensated} requests that compensated price elasticities be calculated.
There is a total of {it:G}^2 such elasticities because there are {it:G} goods,
each of whose quantity consumed can be affected by any one of the {it:G} prices
changing.

{phang2}
{opt uncompensated} requests that the {it:G}^2 uncompensated price elasticities
be calculated.

{phang}
{opt atmeans} requests that elasticities be calculated at the means of the
price, expenditure, and demographic variables.  By default, elasticities are
computed for each observation and then averaged.

{phang}
{opt at(atspec)} specifies the prices, expenditures, and demographic variables'
values at which elasticities are to be calculated.  If you do not specify this
option, elasticities are calculated at the observed values unless you specify
option {cmd:atmeans}, in which case they are calculated at the means of the
variables.  See {mansection R demandsyspostestimationRemarksandexamplesex1_demandsysp:example 1}
in {bf:[R] demandsys postestimation}.  You may not specify option {cmd:at()} if
you request compensated price elasticities.

{phang}
{opt generate(stub)} requests that new variables be generated holding the
observation-level elasticities.  For expenditure elasticities, {it:G} new
variables {it:stub}{cmd:_1}, {it:stub}{cmd:_2}, ..., {it:stub}{cmd:_}{it:G}
will be created, where {it:G} is the number of goods.  For price elasticities,
{it:G}^2 new variables will be created of the form
{it:stub}{cmd:_}{it:g}{cmd:_}{it:h} for {it:g}=1,...,{it:G} and
{it:h}=1,...,{it:G}.  Variable {it:stub}{cmd:_}{it:g}{cmd:_}{it:h} will contain
the percentage change in the quantity of good {it:h} with respect to the price
of good {it:g}.


{marker examples}{...}
{title:Examples}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse food_consumption}{p_end}
{phang2}{cmd:. demandsys aids w_dairy w_proteins w_fruitveg w_flours w_misc,}
         {cmd:prices(p_dairy p_proteins p_fruitveg p_flours p_misc)}
	 {cmd:expenditure(expfd)}

{pstd}Obtain the predicted quantities of good 1{p_end}
{phang2}{cmd:. predict qu1, quantities}

{pstd}Obtain the expenditure elasticities for a consumer, who faces prices
of $3 for all five goods, with a budget of $10,000{p_end}
{phang2}{cmd:. estat elasticities, expenditure at(expfd=10000 p_dairy=3 p_proteins=3 p_fruitveg=3 p_flours=3 p_misc=3)}
{p_end}
