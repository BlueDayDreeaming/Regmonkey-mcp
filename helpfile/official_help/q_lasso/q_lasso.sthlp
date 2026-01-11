{smcl}
{* *! version 1.1.3  30mar2023}{...}
{bf:Datasets for Stata Lasso Reference Manual, Release 18}
{hline}
{p}
Datasets used in the Stata Documentation were selected to demonstrate
 how to use Stata.  Some datasets have been altered to explain a particular
 feature.  Do not use these datasets for
 analysis.
{p_end}
{hline}

    {title:{mansection LASSO coefpath:coefpath}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}
	breathe.dta{col 40}{stata "use https://www.stata-press.com/data/r18/breathe.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/breathe.dta":describe}

    {title:{mansection LASSO elasticnet:elasticnet}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}
	fakesurvey2_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey2_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey2_vl.dta":describe}

    {title:{mansection LASSO Inferenceexamples:Inference examples}}
	breathe.dta{col 40}{stata "use https://www.stata-press.com/data/r18/breathe.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/breathe.dta":describe}
	lassoex.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lassoex.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lassoex.dta":describe}
	mroz.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mroz.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mroz.dta":describe}

    {title:{mansection LASSO lasso:lasso}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection LASSO lassocoef:lassocoef}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}
	mroz2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mroz2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mroz2.dta":describe}
	breathe.dta{col 40}{stata "use https://www.stata-press.com/data/r18/breathe.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/breathe.dta":describe}

    {title:{mansection LASSO lassoexamples:lasso examples}}
	fakesurvey.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey.dta":describe}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}
	lungcancer.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lungcancer.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lungcancer.dta":describe}
	newlungcancer.dta{col 40}{stata "use https://www.stata-press.com/data/r18/newlungcancer.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/newlungcancer.dta":describe}

    {title:{mansection LASSO lassogof:lassogof}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}

    {title:{mansection LASSO lassoinfo:lassoinfo}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}
	mroz2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/mroz2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/mroz2.dta":describe}
	breathe.dta{col 40}{stata "use https://www.stata-press.com/data/r18/breathe.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/breathe.dta":describe}

    {title:{mansection LASSO lassoknots:lassoknots}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}

    {title:{mansection LASSO lassoselect:lassoselect}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}

{hline}

    {title:{mansection LASSO sqrtlasso:sqrtlasso}}
	fakesurvey_vl.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fakesurvey_vl.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fakesurvey_vl.dta":describe}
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
