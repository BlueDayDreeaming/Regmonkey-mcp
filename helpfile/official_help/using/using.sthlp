{smcl}
{* *! version 1.5.0  14jun2021}{...}
{findalias asfrsyntax}{...}
{viewerjumpto "Syntax" "using##syntax"}{...}
{viewerjumpto "Description" "using##description"}{...}
{viewerjumpto "Examples" "using##examples"}{...}
{title:Title}

{pstd}
The using modifier (from {findalias frsyntax})


{marker syntax}{...}
{title:Syntax}

{p 8 16 2}{it:command} {cmd:using} {it:filename}


{marker description}{...}
{title:Description}

{pstd}
This part of Stata's syntax is used by only a few commands, such as
{cmd:infile} and {cmd:outfile}.  After the {cmd:using}, you specify a valid
{it:filename}.  You specify the {it:filename} in quotes if it contains blanks
or other special characters.


{marker examples}{...}
{title:Examples}

    {cmd:. infile a b c using myfile.raw}{right:(All platforms)  }
    {cmd:. infile a b c using \mydata\myfile.raw}{right:(Windows)        }
    {cmd:. infile a b c using ~/mydata/myfile.raw}{right:(Unix)           }
    {cmd:. infile a b c using "~:My Data:myfile.raw"}{right:(Mac)            }

{phang}{cmd:. webuse autotech}{p_end}
{phang}{cmd:. describe}{p_end}
{phang}{cmd:. describe using https://www.stata-press.com/data/r18/autocost}
{p_end}
{phang}{cmd:. merge 1:1 make using https://www.stata-press.com/data/r18/autocost}

{phang}{cmd:. webuse kahn, clear}{p_end}
{phang}{cmd:. istdize death pop age using}
                {cmd:https://www.stata-press.com/data/r18/popkahn,}
		{cmd:by(state) pop(deaths pop) print}
{p_end}
