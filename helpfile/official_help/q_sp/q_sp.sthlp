{smcl}
{* *! version 1.2.3  30mar2023}{...}
{bf:Datasets for Stata Spatial Autoregressive Models Reference Manual, Release 18}
{hline}
{p}
Datasets used in the Stata Documentation were selected to demonstrate
 how to use Stata.  Some datasets have been altered to explain a particular
 feature.  Do not use these datasets for
 analysis.
{p_end}
{hline}

    {title:{mansection SP estatmoran:estat moran}}
	homicide1990.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide1990.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide1990.dta":describe}
	homicide1990_shp.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide1990_shp.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide1990_shp.dta":describe}

    {title:Intro 4 - Preparing data: Data with shapefiles}
	project_cs.dta{col 40}{stata "use https://www.stata-press.com/data/r18/project_cs.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/project_cs.dta":describe}
	project_panel.dta{col 40}{stata "use https://www.stata-press.com/data/r18/project_panel.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/project_panel.dta":describe}

    {title:Intro 7 - Example from start to finish}
	texas_ue.dta{col 40}{stata "use https://www.stata-press.com/data/r18/texas_ue.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/texas_ue.dta":describe}

    {title:{mansection SP spbalance:spbalance}}
	counties.dta{col 40}{stata "use https://www.stata-press.com/data/r18/counties.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/counties.dta":describe}
	cbp05_14co.dta{col 40}{stata "use https://www.stata-press.com/data/r18/cbp05_14co.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/cbp05_14co.dta":describe}

    {title:{mansection SP spivregress:spivregress}}
	dui_southern.dta{col 40}{stata "use https://www.stata-press.com/data/r18/dui_southern.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/dui_southern.dta":describe}
	dui_southern_shp.dta{col 40}{stata "use https://www.stata-press.com/data/r18/dui_southern_shp.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/dui_southern_shp.dta":describe}

    {title:{mansection SP spmatrixcreate:spmatrix create}}
	homicide_1960_1990.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide_1960_1990.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide_1960_1990.dta":describe}
	homicide_1960_1990_shp.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide_1960_1990_shp.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide_1960_1990_shp.dta":describe}

    {title:{mansection SP spmatrixspfrommata:spmatrix spfrommata}}
	exports.dta{col 40}{stata "use https://www.stata-press.com/data/r18/exports.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/exports.dta":describe}

    {title:{mansection SP spregress:spregress}}
	homicide1990.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide1990.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide1990.dta":describe}
	homicide1990_shp.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide1990_shp.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide1990_shp.dta":describe}

    {title:{mansection SP spxtregress:spxtregress}}
	homicide_1960_1990.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide_1960_1990.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide_1960_1990.dta":describe}
	homicide_1960_1990_shp.dta{col 40}{stata "use https://www.stata-press.com/data/r18/homicide_1960_1990_shp.dta":use} | {stata "describe using  https://www.stata-press.com/data/r18/homicide_1960_1990_shp.dta":describe}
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
