{smcl}
{* *! version 1.4.3  30mar2023}{...}
{bf:Datasets for Stata Power, Precision, and Sample-Size Reference Manual, Release 18}
{hline}
{p}
Datasets used in the Stata Documentation were selected to demonstrate
 how to use Stata.  Some datasets have been altered to explain a particular
 feature.  Do not use these datasets for
 analysis.
{p_end}
{hline}

    {title:{mansection PSS-2 poweronemean:power onemean}}
	sat.dta{col 40}{stata "use https://www.stata-press.com/data/r18/sat.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/sat.dta":describe}

    {title:{mansection PSS-2 poweronemean,cluster:power onemean, cluster}}
	sat.dta{col 40}{stata "use https://www.stata-press.com/data/r18/sat.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/sat.dta":describe}

    {title:{mansection PSS-2 powertwomeans,cluster:power twomeans, cluster}}
	dcfd_trial.dta{col 40}{stata "use https://www.stata-press.com/data/r18/dcfd_trial.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/dcfd_trial.dta":describe}

    {title:{mansection PSS-2 powerpairedmeans:power pairedmeans}}
	bpwide.dta{col 40}{stata "use https://www.stata-press.com/data/r18/bpwide.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/bpwide.dta":describe}

    {title:{mansection PSS-2 poweroneproportion:power oneproportion}}
	lbw.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lbw.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lbw.dta":describe}

    {title:{mansection PSS-2 poweroneproportion,cluster:power oneproportion, cluster}}
	infection.dta{col 40}{stata "use https://www.stata-press.com/data/r18/infection.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/infection.dta":describe}

    {title:{mansection PSS-2 powertwoproportions,cluster:power twoproportions, cluster}}
	pneumoniacrt.dta{col 40}{stata "use https://www.stata-press.com/data/r18/pneumoniacrt.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/pneumoniacrt.dta":describe}

    {title:{mansection PSS-2 poweronevariance:power onevariance}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection PSS-2 powertwovariances:power twovariances}}
	fuel.dta{col 40}{stata "use https://www.stata-press.com/data/r18/fuel.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/fuel.dta":describe}

    {title:{mansection PSS-2 poweronecorrelation:power onecorrelation}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection PSS-2 powertwocorrelations:power twocorrelations}}
	genderpsych.dta{col 40}{stata "use https://www.stata-press.com/data/r18/genderpsych.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/genderpsych.dta":describe}

    {title:{mansection PSS-2 poweroneway:power oneway}}
	systolic.dta{col 40}{stata "use https://www.stata-press.com/data/r18/systolic.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/systolic.dta":describe}

    {title:{mansection PSS-2 powertwoway:power twoway}}
	systolic.dta{col 40}{stata "use https://www.stata-press.com/data/r18/systolic.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/systolic.dta":describe}

    {title:{mansection PSS-2 powerrepeated:power repeated}}
	t43.dta{col 40}{stata "use https://www.stata-press.com/data/r18/t43.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/t43.dta":describe}

    {title:{mansection PSS-2 poweroneslope:power oneslope}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection PSS-2 powerrsquared:power rsquared}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection PSS-2 powerpcorr:power pcorr}}
	auto.dta{col 40}{stata "use https://www.stata-press.com/data/r18/auto.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/auto.dta":describe}

    {title:{mansection PSS-2 powercmh:power cmh}}
	ulcer.dta{col 40}{stata "use https://www.stata-press.com/data/r18/ulcer.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/ulcer.dta":describe}

    {title:{mansection PSS-2 powermcc:power mcc}}
	lowbirth2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/lowbirth2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/lowbirth2.dta":describe}

    {title:{mansection PSS-2 powertrend:power trend}}
	infants.dta{col 40}{stata "use https://www.stata-press.com/data/r18/infants.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/infants.dta":describe}
	infants2.dta{col 40}{stata "use https://www.stata-press.com/data/r18/infants2.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/infants2.dta":describe}

    {title:{mansection PSS-2 powercox:power cox}}
	myeloma.dta{col 40}{stata "use https://www.stata-press.com/data/r18/myeloma.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/myeloma.dta":describe}

    {title:{mansection PSS-2 powerlogrank:power logrank}}
	drug.dta{col 40}{stata "use https://www.stata-press.com/data/r18/drug.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/drug.dta":describe}

    {title:{mansection PSS-2 powerlogrank,cluster:power logrank, cluster}}
	eartubes.dta{col 40}{stata "use https://www.stata-press.com/data/r18/eartubes.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/eartubes.dta":describe}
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
