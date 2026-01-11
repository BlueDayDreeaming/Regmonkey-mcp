{smcl}
{* *! version 1.0.0  06mar2023}{...}
{vieweralsosee "[P] File formats .dtas" "mansection P Fileformats.dtas"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[P] File formats .dta" "help dta"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames describe" "help frames describe"}{...}
{vieweralsosee "[D] frames save" "help frames save"}{...}
{vieweralsosee "[D] frames use" "help frames use"}{...}
{viewerjumpto "Description" "dtas##description"}{...}
{viewerjumpto "Remarks" "dtas##remarks"}{...}
{p2colset 1 27 29 2}{...}
{p2col:{bf:[P] File formats .dtas} {hline 2}}Description of Stata frameset
(.dtas) file format{p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
A Stata frameset file, or {cmd:.dtas} file, stores a set of frames.  A
{cmd:.dtas} file is essentially a collection of Stata datasets ({cmd:.dta})
with some additional bookkeeping information.  The Stata {cmd:.dtas} file
format is described here for programmers who need to write code to read and
write {cmd:.dtas} files.


{marker remarks}{...}
{title:Remarks}

{pstd}
A {cmd:.dtas} file is saved by {helpb frames save}, which internally calls
Stata's {helpb zipfile} command to compress files for all frames being saved.
The zip archive created contains every frame saved as a Stata dataset
({cmd:.dta}).  A text file named {cmd:.frameinfo} is also needed to create a
{cmd:.dtas} file; {cmd:.frameinfo} contains a mapping of the frame names and
their saved {cmd:.dta} filenames.  An example of a {cmd:.frameinfo} file is
provided below.

{pstd}
In addition to {cmd:.frameinfo}, an optional header file (with extension 
{cmd:.hdr}) may be saved for each dataset.  The header file allows 
{helpb frames describe} to efficiently work with large datasets.  The header
file is constructed using the following (the {cmd:headeronly} option is not
documented):

	{cmd:save} {it:filename}, {cmd:headeronly} 

{pstd}
We now show how a set of frames can be "manually" compressed into a {cmd:.dtas}
file.  We also show how all the original {cmd:.dta} and other files can be
retrieved from the {cmd:.dtas} file.

{pstd}
Suppose you want to create a frameset ({cmd:.dtas}) file with the {cmd:auto}
and {cmd:auto2} datasets that come with Stata.  The following code uses
{helpb frames prefix} to load and save the datasets with {helpb sysuse} and
{helpb save}, respectively.  We also save the {cmd:.hdr} file (which is
optional) for {cmd:auto2}.

	{cmd:clear all}
	{cmd:frame create A}
	{cmd:frame A} {cmd:{c -(}}
		{cmd:sysuse auto}
                {cmd:save auto.dta}
	{cmd:{c )-}}
	{cmd:frame create B}
	{cmd:frame B} {cmd:{c -(}}
		{cmd:sysuse auto2}
		{cmd:save auto2.dta}
		{cmd:save auto2.hdr, headeronly}
	{cmd:{c )-}}

{pstd}
We also need to create the text file {cmd:.frameinfo}, which would look like
the following:

	{hline 20} .frameinfo {hline 3}
	{cmd:*! VERSION 1}
	{cmd:*! COMPLEVEL 1}
	{cmd:A auto 118}
	{cmd:B auto2 118}
	{hline 20} .frameinfo {hline 3}

{pstd}
The first line is the version number, starting with 1, of the {cmd:.frameinfo}
file.  The version number may change if the format of the file changes in the
future.  The second line is the compression level that {cmd:zipfile} uses.
{cmd:COMPLEVEL} has no effect in {cmd:.frameinfo}.

{pstd}
Each of the remaining lines represents one frame with three columns: 1) frame
name, 2) corresponding {cmd:.dta} filename, and 3) dataset format number.  The
dataset filename must be specified without any extension.  Also, it follows
all {help filename:filenaming conventions}, except that spaces are not
allowed.  The frame name and its corresponding {cmd:.dta} filename can be
different.  The {help dta:format number}, such as 118, is the format of the
Stata dataset.

{pstd}
We can now use {cmd:zipfile} to compress the files (specified in any order) and
save a {cmd:.dtas} file (here called {cmd:autos.dtas}) using option 
{cmd:saving()}:

{phang2}
	{cmd:zipfile .frameinfo auto.dta auto2.dta auto2.hdr, saving(autos.dtas) complevel(1)}

{pstd}
We can load and describe {cmd:autos.dtas} by typing

	{cmd:clear all}
	{cmd:frames use autos}
	{cmd:frames describe}

{pstd}
All the original files used to create {cmd:autos.dtas} can be retrieved with

	{cmd:unzipfile autos.dtas}

{pstd}
In our examples, we used Stata commands {helpb zipfile} and {helpb unzipfile},
but the same results can be achieved with zip commands in various operating
systems.
{p_end}
