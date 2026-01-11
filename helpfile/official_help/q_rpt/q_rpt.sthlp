{smcl}
{* *! version 1.1.4  30mar2023}{...}
{bf:Datasets for Stata Reporting Reference Manual, Release 18}
{hline}
{p}
Datasets used in the Stata Documentation were selected to demonstrate
 how to use Stata.  Some datasets have been altered to explain a particular
 feature.  Do not use these datasets for
 analysis.
{p_end}
{hline}

    {title:{mansection RPT Dynamicdocumentsintro:Dynamic documents intro}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection RPT dyndoc:dyndoc}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection RPT dyntext:dyntext}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection RPT markdown:markdown}}
	destring1.dta{col 40}{stata "use https://www.stata-press.com/data/r18/destring1.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/destring1.dta":describe}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection RPT putdocxintro:putdocx intro}}
	lbw.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lbw.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lbw.dta":describe}

    {title:{mansection RPT putdocxcollect:putdocx collect}}
	nhanes2l.dta{col 40}{stata "use https://www.stata-press.com/data/r18/nhanes2l.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/nhanes2l.dta":describe}

    {title:{mansection RPT putdocxparagraph:putdocx paragraph}}
	lbw.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lbw.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lbw.dta":describe}

    {title:{mansection RPT putdocxtable:putdocx table}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}
	nhanes2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/nhanes2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/nhanes2.dta":describe}

    {title:{mansection RPT putexcel:putexcel}}
	website.dta{col 40}{stata "use https://www.stata-press.com/data/r18/website.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/website.dta":describe}

    {title:{mansection RPT putexceladvanced:putexcel advanced}}
	website.dta{col 40}{stata "use https://www.stata-press.com/data/r18/website.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/website.dta":describe}

    {title:{mansection RPT putpdfintro:putpdf intro}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection RPT putpdfcollect:putpdf collect}}
	nhanes2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/nhanes2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/nhanes2.dta":describe}

    {title:{mansection RPT putpdfparagraph:putpdf paragraph}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection RPT putpdftable:putpdf table}}
	census9.dta{col 40}{stata "use https://www.stata-press.com/data/r18/census9.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/census9.dta":describe}
	nhanes2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/nhanes2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/nhanes2.dta":describe}

{hline}

    {title:{mansection RPT setdocx:set docx}}
	lbw.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lbw.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lbw.dta":describe}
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
