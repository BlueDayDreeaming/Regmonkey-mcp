{smcl}
{* *! version 1.0.1  02mar2022}{...}
{vieweralsosee "[BAYES] bayesirf" "mansection BAYES bayesirf"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TS] irf" "help irf"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[BAYES] bayes: dsge" "help bayes dsge"}{...}
{vieweralsosee "[BAYES] bayes: dsgenl" "help bayes dsgenl"}{...}
{vieweralsosee "[BAYES] bayes: var" "help bayes var"}{...}
{viewerjumpto "Syntax" "bayesirf##syntax"}{...}
{viewerjumpto "Description" "bayesirf##description"}{...}
{viewerjumpto "Links to PDF documentation" "bayesirf##linkspdf"}{...}
{viewerjumpto "Examples" "bayesirf##examples"}{...}
{p2colset 1 21 23 2}{...}
{p2col:{bf:[BAYES] bayesirf} {hline 2}}Bayesian IRFs, dynamic-multiplier
functions, and FEVDs{p_end}
{p2col:}({mansection BAYES bayesirf:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker syntax}{...}
{title:Syntax}

{p 8 15 2}
{cmd:bayesirf} {it:subcommand} ... [{cmd:,} ...]

{synoptset 10}{...}
{synopthdr:subcommand}
{synoptline}
{synopt :{helpb bayesirf create:create}}create IRF file containing IRFs, dynamic-multiplier functions, and FEVDs;
    {manhelp bayesirf_create BAYES:bayesirf create}{p_end}
{synopt :{helpb irf set:set}}set the active IRF file;
    {manhelp irf_set TS:irf set}{p_end}

{synopt :{helpb bayesirf graph:graph}}graph results from active file;
    {manhelp bayesirf_graph BAYES:bayesirf graph}{p_end}
{synopt :{helpb bayesirf cgraph:cgraph}}combine graphs of IRFs, dynamic-multiplier functions, and FEVDs;
    {manhelp bayesirf_cgraph BAYES:bayesirf cgraph}{p_end}
{synopt :{helpb bayesirf ograph:ograph}}graph overlaid IRFs, dynamic-multiplier functions, and FEVDs;
    {manhelp bayesirf_ograph BAYES:bayesirf ograph}{p_end}
{synopt :{helpb bayesirf table:table}}create tables of IRFs, dynamic-multiplier functions, and FEVDs from active file;
    {manhelp bayesirf_table BAYES:bayesirf table}{p_end}
{synopt :{helpb bayesirf ctable:ctable}}combine tables of IRFs, dynamic-multiplier functions, and FEVDs;
    {manhelp bayesirf_ctable BAYES:bayesirf ctable}{p_end}

{synopt :{helpb irf describe:describe}}describe contents of active file;
    {manhelp irf_describe TS:irf describe}{p_end}
{synopt :{helpb irf add:add}}add results from an IRF file to the active IRF file;
     {manhelp irf_add TS:irf add}{p_end}
{synopt :{helpb irf drop:drop}}drop IRF results from active file;
     {manhelp irf_drop TS:irf drop}{p_end}
{synopt :{helpb irf rename:rename}}rename IRF results within a file;
     {manhelp irf_rename TS:irf rename}{p_end}
{synoptline}
{p 4 6 2}
{cmd:bayesirf} can be used after
{cmd:bayes: var}, {cmd:bayes: dsge} or {cmd:bayes: dsgenl}; see
{manhelp bayes_var BAYES:bayes: var},
{manhelp bayes_dsge BAYES:bayes: dsge}, or
{manhelp bayes_dsgenl BAYES:bayes: dsgenl}.{p_end}
{p 4 6 2}
{cmd:bayesirf set}, {cmd:describe}, {cmd:add}, {cmd:drop}, and {cmd:rename}
have the same syntax as their respective {cmd:irf} commands.


{marker description}{...}
{title:Description}

{pstd}
{cmd:bayesirf} creates and manipulates Bayesian impulse-response function
(IRF) files that contain estimates
of the IRFs, dynamic-multiplier functions, and forecast-error variance
decompositions (FEVDs) created after estimation by {cmd:bayes: var}; see
{manhelp bayes_var BAYES:bayes: var}.

{pstd}
{cmd:bayesirf} creates and manipulates Bayesian IRF files that contain
estimates of the IRFs created after estimation by {cmd:bayes: dsge} or
{cmd:bayes: dsgenl}; see
{manhelp bayes_dsge BAYES:bayes: dsge} or
{manhelp bayes_dsgenl BAYES:bayes: dsgenl}.

{pstd}
IRFs and FEVDs are described in {manhelp irf TS}.


{marker linkspdf}{...}
{title:Links to PDF documentation}

        {mansection BAYES bayesirfQuickstart:Quick start}

        {mansection BAYES bayesirfRemarksandexamples:Remarks and examples}

{pstd}
The above sections are not included in this help file.


{marker examples}{...}
{title:Examples}

    {title:Examples for bayesirf set}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse lutkepohl2}{p_end}

{pstd}Fit Bayesian vector autoregression model and save MCMC results{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var dln_inc dln_consump}{p_end}

{pstd}Create results2.irf and make it the active IRF file{p_end}
{phang2}{cmd:. bayesirf set results2}{p_end}

{pstd}Identify name of active file{p_end}
{phang2}{cmd:. bayesirf set}{p_end}

{pstd}Save estimated IRFs and FEVDs under {cmd:order1} in
{cmd:results2.irf}{p_end}
{phang2}{cmd:. bayesirf create order}{p_end}

{pstd}Erase existing {cmd:results2.irf} file and create a new, empty
    {cmd:results2.irf} file{p_end}
{phang2}{cmd:. bayesirf set results2, replace}{p_end}


    {title:Examples for bayesirf describe}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
{phang2}{cmd:. bayesirf set myirfs, replace}{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var ogap fedfunds inflation}{p_end}

{pstd}Create IRF results using various orderings of the endogenous
variables{p_end}
{phang2}{cmd:. bayesirf create order1}{p_end}
{phang2}{cmd:. bayesirf create order2, order(fedfunds ogap inflation)}{p_end}
{phang2}{cmd:. bayesirf create order3, order(inflation ogap fedfunds)}{p_end}

{pstd}Display short summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}{p_end}

{pstd}Display results for model {cmd:order1}{p_end}
{phang2}{cmd:. bayesirf describe order1}{p_end}


    {title:Examples for bayesirf add}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}
    
{pstd}Fit a Bayesian VAR model{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var inflation ogap fedfunds}{p_end}
    
{pstd}Create IRF results {cmd:original}, {cmd:order2} and save them in files
    {cmd:irf1} and {cmd:irf2}, respectively{p_end}
{phang2}{cmd:. bayesirf create original, set(irf1, replace)}{p_end}
{phang2}{cmd:. bayesirf create order2, order(fedfunds inflation ogap) set(irf2, replace)}{p_end}
    
{pstd}Copy IRF results {cmd:original} to the active file giving them the nam
    {cmd:order1}{p_end}
{phang2}{cmd:. bayesirf add order1 = original, using(irf1)}{p_end}
    
{pstd}Create new IRF results and save them in new file {cmd:irf3}{p_end}
{phang2}{cmd:. bayesirf create order3, order(inflation fedfunds ogap) set(irf3, replace)}{p_end}
    
{pstd}Copy all IRF results in file {cmd:irf2} into the active file
{cmd:irf3}{p_end}
{phang2}{cmd:. bayesirf add _all, using(irf2)}{p_end}
    
{pstd}Display summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}{p_end}


    {title:Examples for bayesirf drop}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}

{pstd}Create IRF results order1 and order2 using various orderings of the
    endogenous variables{p_end}
{phang2}{cmd:. bayesirf set irf1, replace}{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var inflation ogap fedfunds}{p_end}
{phang2}{cmd:. bayesirf create order1}{p_end}
{phang2}{cmd:. bayesirf create order2, order(fedfunds inflation ogap)}{p_end}

{pstd}Display short summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}{p_end}

{pstd}Drop IRF results order1{p_end}
{phang2}{cmd:. bayesirf drop order1}{p_end}

{pstd}Display summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}{p_end}


    {title:Examples for bayesirf rename}

{pstd}Setup{p_end}
{phang2}{cmd:. webuse usmacro}{p_end}

{pstd}Create IRF results {cmd:order1} and {cmd:order2} using various
 orderings of the endogenous variables{p_end}
{phang2}{cmd:. bayesirf set irf1, replace}{p_end}
{phang2}{cmd:. bayes, saving(varmodel): var inflation ogap fedfunds}{p_end}
{phang2}{cmd:. bayesirf create order1}{p_end}
{phang2}{cmd:. bayesirf create order2, order(fedfunds inflation ogap)}{p_end}

{pstd}Display short summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}{p_end}

{pstd}Rename IRF results order1{p_end}
{phang2}{cmd:. bayesirf rename order1 original}{p_end}

{pstd}Display summary of IRF results{p_end}
{phang2}{cmd:. bayesirf describe}{p_end}
