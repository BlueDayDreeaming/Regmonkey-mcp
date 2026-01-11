{smcl}
{* *! version 1.2.3  30mar2023}{...}
{bf:Datasets for Stata Extended Regression Models Reference Manual, Release 18}
{hline}
{p}
Datasets used in the Stata Documentation were selected to demonstrate
 how to use Stata.  Some datasets have been altered to explain a particular
 feature.  Do not use these datasets for
 analysis.
{p_end}
{hline}

    {title:Intro 7 - Model interpretation}
	ermexample.dta{col 40}{stata "use https://www.stata-press.com/data/r18/ermexample.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/ermexample.dta":describe}

    {title:Intro 9 - Conceptual introduction via worked example}
	wellness.dta{col 40}{stata "use https://www.stata-press.com/data/r18/wellness.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/wellness.dta":describe}

    {title:Example 1a - Linear regression with continuous endogenous covariate}
	class10.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10.dta":describe}

    {title:Example 1b - Interval regression with continuous endogenous covariate}
	class10.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10.dta":describe}

    {title:Example 1c - Interval regression with endogenous covariate and sample selection}
	class10.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10.dta":describe}

    {title:Example 2a - Linear regression with binary endogenous covariate}
	wageed.dta{col 40}{stata "use https://www.stata-press.com/data/r18/wageed.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/wageed.dta":describe}

    {title:Example 2b - Linear regression with exogenous treatment}
	wageed.dta{col 40}{stata "use https://www.stata-press.com/data/r18/wageed.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/wageed.dta":describe}

    {title:Example 2c - Linear regression with endogenous treatment}
	wageed.dta{col 40}{stata "use https://www.stata-press.com/data/r18/wageed.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/wageed.dta":describe}

    {title:Example 3a - Probit regression with continuous endogenous covariate}
	class10.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10.dta":describe}

    {title:Example 3b - Probit regression with endogenous covariate and treatment}
	class10.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10.dta":describe}

    {title:Example 4a - Probit regression with endogenous sample selection}
	heartsm.dta{col 40}{stata "use https://www.stata-press.com/data/r18/heartsm.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/heartsm.dta":describe}

    {title:Example 4b - Probit regression with endogenous treatment and sample selection}
	heartsm.dta{col 40}{stata "use https://www.stata-press.com/data/r18/heartsm.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/heartsm.dta":describe}

    {title:Example 5 - Probit regression with endogenous ordinal treatment}
	heartsm.dta{col 40}{stata "use https://www.stata-press.com/data/r18/heartsm.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/heartsm.dta":describe}

    {title:Example 6a - Ordered probit regression with endogenous treatment}
	womenhlth.dta{col 40}{stata "use https://www.stata-press.com/data/r18/womenhlth.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/womenhlth.dta":describe}

    {title:Example 6b - Ordered probit regression with endogenous treatment and sample selection}
	womenhlth.dta{col 40}{stata "use https://www.stata-press.com/data/r18/womenhlth.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/womenhlth.dta":describe}

    {title:Example 7 - Random-effects regression with continuous endogenous covariate}
	nlswork.dta{col 40}{stata "use https://www.stata-press.com/data/r18/nlswork.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/nlswork.dta":describe}

    {title:Example 8a - Random effects in one equation and endogenous covariate}
	class10re.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10re.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10re.dta":describe}

    {title:Example 8b - Random effects, endogenous covariate, and endogenous sample selection}
	class10re.dta{col 40}{stata "use https://www.stata-press.com/data/r18/class10re.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/class10re.dta":describe}

    {title:Example 9 - Ordered probit regression with endogenous treatment and random effects}
	womenhlthre.dta{col 40}{stata "use https://www.stata-press.com/data/r18/womenhlthre.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/womenhlthre.dta":describe}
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
