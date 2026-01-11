{smcl}
{* *! version 1.2.2  30mar2023}{...}
{bf:Datasets for Stata Finite Mixture Models Reference Manual, Release 18}
{hline}
{p}
Datasets used in the Stata Documentation were selected to demonstrate
 how to use Stata.  Some datasets have been altered to explain a particular
 feature.  Do not use these datasets for
 analysis.
{p_end}
{hline}

    {title:{mansection FMM fmmintro:fmm intro}}
	stamp.dta{col 40}{stata "use https://www.stata-press.com/data/r18/stamp.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/stamp.dta":describe}

    {title:Example 1a - Mixture of linear regression models}
	mus03sub.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mus03sub.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mus03sub.dta":describe}

    {title:Example 1b - Covariates for class membership}
	mus03sub.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mus03sub.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mus03sub.dta":describe}

    {title:Example 1c - Testing coefficients across class models}
	mus03sub.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mus03sub.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mus03sub.dta":describe}

    {title:Example 1d - Component-specific covariates}
	mus03sub.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mus03sub.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mus03sub.dta":describe}

    {title:Example 2 - Mixture of Poisson regression models}
	gsem_mixture.dta{col 40}{stata "use https://www.stata-press.com/data/r18/gsem_mixture.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/gsem_mixture.dta":describe}

    {title:Example 3 - Zero-inflated models}
	fish2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fish2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fish2.dta":describe}

    {title:Example 4 - Mixture cure models for survival data}
	lenses.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lenses.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lenses.dta":describe}
{hline}

{p}
StataCorp gratefully acknowledges that some datasets in the Reference
 Manuals are proprietary and have been used in our printed documentation
  with the express permission of the copyright holders. If any copyright
 holder believes that by making these datasets available to the public,
 StataCorp is in violation of the letter or spirit of any such agreement,
 please contact {browse "mailto:tech-support@stata.com":tech-support@stata.com}
 and any such materials will be removed from this webpage.
{p_end}
