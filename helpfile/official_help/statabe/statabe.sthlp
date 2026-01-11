{smcl}
{* *! version 2.0.1  25jan2021}{...}
{vieweralsosee "[R] about" "help about"}{...}
{vieweralsosee "[D] Data types" "help data_types"}{...}
{vieweralsosee "[D] memory" "help memory"}{...}
{vieweralsosee "[R] set" "help set"}{...}
{vieweralsosee "[U] 5 Editions of Stata" "help editions"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "limits" "help limits"}{...}
{vieweralsosee "Stata/MP" "help statamp"}{...}
{vieweralsosee "Stata/SE" "help statase"}{...}
{viewerjumpto "Using Stata/BE" "statabe##use"}{...}
{viewerjumpto "Contents" "statabe##contents"}{...}
{marker use}{...}
{title:Using Stata/BE}

{pstd}
There are three editions of Stata:

{col 13}Edition{col 29}Description
{col 13}{hline 47}
{col 10}-> {bf:Stata/BE}{col 29}basic version 
{col 13}{bf:Stata/SE}{col 29}Stata/BE + large datasets
{col 13}{bf:Stata/MP}{col 29}Stata/SE + parallel processing
{col 13}{hline 47}
{col 13}See {bf:{help editions:[U] 5 Editions of Stata}} for descriptions

{pstd}
To determine which edition of Stata you are running, type

	    {cmd:. about}

{pstd}
If you are using a different edition of Stata, click on the appropriate
link:

{col 13}{hline 47}
{col 13}{bf:{help statase:Stata/SE}}{col 29}Using Stata/SE
{col 13}{bf:{help statamp:Stata/MP}}{col 29}Using Stata/MP
{col 13}{hline 47}

{pstd}
For information on upgrading to Stata/SE or Stata/MP, point your
browser to {browse "https://www.stata.com"}.


{marker contents}{...}
{title:Contents}

	1. {help statabe##starting:Starting Stata/BE}

	2. {help statabe##setting:Setting Stata/BE's limits}

	3. {help statabe##dta:Sharing .dta datasets with non-BE users}

	4. {help statabe##query:Querying memory usage}

	5. {help statabe##programming:Advice to programmers: Determining edition}



{marker starting}{...}
{title:1. Starting Stata/BE}

{pstd}
You start Stata/BE as follows:

{p 8 12 4}
    Windows:{break}
	Select {bf:Start > All Programs > Stata {ccl stata_version} > StataBE {ccl stata_version}}

{p 8 12 4}
    Mac:{break}
        Double-click the file {hi:Stata.do} from the {hi:data} folder, or
        double-click the {hi:Stata} icon from the {hi:Stata} folder.

{p 8 12 4}
    Unix:{break}
	At the Unix command prompt, type {cmd:xstata} to invoke the
	GUI version of Stata/BE, or type {cmd:stata} to invoke the
	console version.


{marker setting}{...}
{title:2. Setting Stata/BE's limits}

{pstd}
The limit for Stata/BE is

{p 8 16 4}
    1.  {cmd:maxvar}{break}
	    The maximum number of variables allowed in a dataset.
	    This limit is set to 2,048 and cannot be reset.


{marker dta}{...}
{title:3. Sharing .dta datasets with non-BE users}

{pstd}
You may share datasets with Stata/SE and Stata/MP users with no changes 
necessary.


{marker query}{...}
{title:4. Querying memory usage}

{pstd}
The command

	    {cmd:. memory}

{pstd}
will display the current memory report and the command 

	    {cmd:. query memory}

{pstd}
will display the current memory settings.
See {help memory:help memory}.


{marker programming}{...}
{title:5. Advice to programmers: Determining edition}

{pstd}
Programmers can determine which edition of Stata is running by 
examining the {help creturn} values

		                 creturn values
                        {c |} {cmd:c(edition)   c(SE)     c(MP)}
	    {hline 12}{c +}{hline 30}
	    Stata/BE    {c |}  "{cmd:BE}"         0         0
	    Stata/SE    {c |}  "{cmd:BE}"         1         0
	    Stata/MP    {c |}  "{cmd:BE}"         1         1
	    {hline 12}{c BT}{hline 30}
