{smcl}
{* *! version 1.0.10  08aug2022}{...}
{vieweralsosee "[TABLES]" "mansection TABLES"}{...}
{viewerjumpto "Description" "tables_intro##description"}{...}
{viewerjumpto "Resources" "tables_intro##resources"}{...}
{p2colset 1 24 26 2}{...}
{p2col:{bf:Tables introduction }{hline 2}}Introduction to tables and
collections{p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
Customizable tables allow researchers to effectively communicate 
the results of their analyses.

{pstd}
The {cmd: collect} suite of commands creates customized tables.

{pstd} 
The process of building a table begins with collecting results from
one or more Stata commands.  For example, you can collect summary 
statistics, results from hypothesis tests, regression results, 
and results of tests performed after model fitting.  We call the
collected results from one or more commands collections.

{pstd}
Once you have results in a collection, you can lay out the results 
into a one-way, two-way, or multiway table.  You can customize the 
headers, labels, formatting of results, and more.

{pstd}
When you have finalized your table, you can export it to 
Microsoft Word, Microsoft Excel, PDF, HTML, LaTeX,
SMCL, or Markdown.

{pstd}
If you create similar tables regularly, you can save the 
style you created and apply it to other collections of results.


{marker resources}{...}
{title:Resources}

{pstd}
If you are new to {cmd:collect}, see the introductions in the following manual 
entries:{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manlink TABLES Intro}}Introduction{p_end}
{synopt :{manlink TABLES Intro 1}}How to read this manual{p_end}
{synopt :{manlink TABLES Intro 2}}A tour of concepts and commands{p_end}
{synopt :{manlink TABLES Intro 3}}Workflow outline{p_end}
{synopt :{manlink TABLES Intro 4}}Overview of commands{p_end}
{synopt :{manlink TABLES Intro 5}}Other tabulation commands{p_end}
{synoptline}


{pstd}
Once you are familiar with the basics, you can see the {cmd: collect} 
suite of commands in action with examples that demonstrate the full 
process of collecting results and building and customizing tables.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manlink TABLES Example 1}}Table of means, standard deviations, and
correlations{p_end}
{synopt :{manlink TABLES Example 2}}Table of medians and rank-sum test
results{p_end}
{synopt :{manlink TABLES Example 3}}Table of comparative summary
statistics{p_end}
{synopt :{manlink TABLES Example 4}}Table of t test results{p_end}
{synopt :{manlink TABLES Example 5}}Table of regression coefficients and
confidence intervals{p_end}
{synopt :{manlink TABLES Example 6}}Table comparing regression results{p_end}
{synopt :{manlink TABLES Example 7}}Table of regression results using survey
data{p_end}
{synoptline}


{pstd}
When you are ready to build and customize your own table, the 
entries below provide detailed information on the commands that you 
can use in each step of the process.

{pstd}
The first step in creating a customized table is to collect results from
Stata commands.{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_get TABLES:collect get}}Collect results from a Stata command{p_end}
{synoptline}


{pstd}
After collecting results, you can explore the contents of your collection and
make modifications.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_dims TABLES:collect dims}}List dimensions in a collection{p_end}
{synopt :{manhelp collect_levelsof TABLES:collect levelsof}}List levels of a dimension{p_end}
{synopt :{manhelp collect_rename TABLES:collect rename}}Rename a collection{p_end}
{synopt :{manhelp collect_composite TABLES:collect composite}}Manage composite results in a collection{p_end}
{synopt :{manhelp collect_recode TABLES:collect recode}}Recode dimension levels in a collection{p_end}
{synopt :{manhelp collect_remap TABLES:collect remap}}Remap tags in a collection{p_end}
{synopt :{manhelp collect_addtags TABLES:collect addtags}}Add tags to items{p_end}
{synoptline}


{pstd}
You can then arrange the results in the collection into a table by 
specifying what belongs on the rows and columns (and perhaps
even separate tables).{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_layout TABLES:collect layout}}Specify table layout for the current collection{p_end}
{synopt :{manlink TABLES Collection principles}}Tags, dimensions, levels, and layout from first principles{p_end}
{synopt :{manhelp collect_style_autolevels TABLES:collect style autolevels}}Collection styles for automatic dimension levels{p_end}
{synoptline}


{pstd}
You can modify the contents of the row, column, and table headers.  You can
also customize the labels that appear in the headers.{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_style_header TABLES:collect style header}}Collection styles for hiding and showing header components{p_end}
{synopt :{manhelp collect_style_column TABLES:collect style column}}Collection styles for column headers{p_end}
{synopt :{manhelp collect_style_row TABLES:collect style row}}Collection styles for row headers{p_end}
{synopt :{manhelp collect_style_table TABLES:collect style table}}Collection styles for table headers{p_end}
{synopt :{manhelp collect_label TABLES:collect label}}Manage custom labels in
a collection{p_end}
{synoptline}


{pstd}
You can add stars denoting statistical significance, and you can 
change the numeric format, font, borders, margins, and other
aspects of the cells in your table.  You can add a title and notes.
You may also try one of Stata's predefined styles.{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_stars TABLES:collect stars}}Add stars for
significant results in a collection{p_end}
{synopt :{manhelp collect_style_cell TABLES:collect style cell}}Collection styles for cells{p_end}
{synopt :{manhelp Appendix_for_collect_style_cell TABLES:Appendix for collect style cell}}Appendix for collect style cell{p_end}
{synopt :{manhelp collect_title TABLES:collect title}}Add a custom table title in a collection{p_end}
{synopt :{manhelp collect_notes TABLES:collect notes}}Add table notes in a collection{p_end}
{synopt :{manhelp Predefined_styles TABLES:Predefined styles}}Predefined collection styles{p_end}
{synoptline}


{pstd}
For tables of regression results, you can specify whether base levels, empty 
cells, and omitted variables should be displayed or omitted from your table.
You can also control placement of the intercept.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_style_showbase TABLES:collect style showbase}}Collection styles for displaying base levels{p_end}
{synopt :{manhelp collect_style_showempty TABLES:collect style showempty}}Collection styles for displaying empty cells{p_end}
{synopt :{manhelp collect_style_showomit TABLES:collect style showomit}}Collection styles for displaying omitted coefficients{p_end}
{synopt :{manhelp collect_style__cons TABLES:collect style _cons}}Collection styles for intercept position{p_end}
{synoptline}


{pstd}
As you make changes, you can preview your table at each step.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_preview TABLES:collect preview}}Preview the table in a collection{p_end}
{synoptline}


{pstd}
Once you have finalized your table, you can export it to Microsoft Word, 
Microsoft Excel, PDF, HTML, Markdown, or LaTeX.  You can also use
additional formatting features when exporting tables to HTML, Word, 
and PDF.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_style_html TABLES:collect style html}}Collection styles for HTML files{p_end}
{synopt :{manhelp collect_style_putdocx TABLES:collect style putdocx}}Collection styles for putdocx{p_end}
{synopt :{manhelp collect_style_putpdf TABLES:collect style putpdf}}Collection styles for putpdf{p_end}
{synopt :{manhelp collect_export TABLES:collect export}}Export table from a collection{p_end}
{synoptline}


{pstd}
If you prefer to work interactively, you can lay out your table, modify
labels, headers, and cell appearance, and export your tables interactively
with the {cmd:Tables Builder}.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp Tables_Builder TABLES:Tables Builder}}Tables Builder{p_end}
{synoptline}


{pstd}
If you work with multiple collections in memory, you have access
to utilities for creating and managing these collections.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_create TABLES:collect create}}Create a new collection{p_end}
{synopt :{manhelp collect_copy TABLES:collect copy}}Copy a collection{p_end}
{synopt :{manhelp collect_combine TABLES:collect combine}}Combine collections{p_end}
{synopt :{manhelp collect_dir TABLES:collect dir}}Display names of all collections in memory{p_end}
{synopt :{manhelp collect_drop TABLES:collect drop}}Drop collections from memory{p_end}
{synopt :{manhelp collect_clear TABLES:collect clear}}Clear all collections in memory{p_end}
{synopt :{manhelp collect_set TABLES:collect set}}Set the current (active) collection{p_end}
{synoptline}


{pstd}
You can save a collection and resume working on it at a later time.
You can also save style specifications and the table layout so they 
can be applied to other collections.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_save TABLES:collect save}}Save a collection to disk{p_end}
{synopt :{manhelp collect_use TABLES:collect use}}Use a collection from disk{p_end}
{synopt :{manhelp collect_style_save TABLES:collect style save}}Save collection styles to disk{p_end}
{synopt :{manhelp collect_style_use TABLES:collect style use}}Use collection styles from disk{p_end}
{synopt :{manhelp collect_style_clear TABLES:collect style clear}}Clear all collection styles{p_end}
{synoptline}


{pstd}
After applying collection styles from an external file and making several
edits, you may want to check the current settings.  You can query style
properties for row headers, base levels, the position of the intercept, and
more.

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp collect_query TABLES:collect query}}Query collection style properties{p_end}
{synoptline}


{pstd}
You can change the labels and style that are used by default by {cmd:collect}
and {cmd:table} and also change other settings.

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp set_collect_double TABLES:set collect_double}}Storage type settings for collections{p_end}
{synopt :{manhelp set_collect_label TABLES:set collect_label}}Label settings for collections{p_end}
{synopt :{manhelp set_collect_style TABLES:set collect_style}}Style settings for collections{p_end}
{synopt :{manhelp set_collect_warn TABLES:set collect_warn}}Warning settings for collections{p_end}
{synopt :{manhelp set_table_style TABLES:set table_style}}Default style settings for table{p_end}
{synoptline}


{pstd}
Refer to the glossary if you came across an unfamiliar term.
{p_end}

{synoptset 40}{...}
{synoptline}
{synopt :{manhelp tables_glossary TABLES:Glossary}}Glossary{p_end}
{synoptline}
{p2colreset}{...}
