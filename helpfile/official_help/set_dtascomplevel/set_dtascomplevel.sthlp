{smcl}
{* *! version 1.0.0  21feb2023}{...}
{vieweralsosee "[R] set" "mansection R set"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames save" "help frames save"}{...}
{vieweralsosee "[D] frames use" "help frames use"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[D] frames describe" "help frames describe"}{...}
{viewerjumpto "Syntax" "set_dtascomplevel##syntax"}{...}
{viewerjumpto "Description" "set_dtascomplevel##description"}{...}
{title:Title}

{phang}Set the compression level for frames save


{marker syntax}{...}
{title:Syntax}

{p 8 22 2}
        {cmd:set} {cmd:dtascomplevel} {it:#}


{marker description}{...}
{title:Description}

{pstd}
{cmd: set dtascomplevel} sets the compression level for {cmd:frames save}.
{it:#} can be any integer between 0 and 9.  The default is 1.  The compression
level can be overridden with the {opt complevel(#)} option of
{helpb frames save}.

{pstd}
The compression level is a measure of the compression quality in terms of the
size of the compressed file -- the higher the compression level, the smaller
the compressed file.  However, a higher compression level means more time is
needed for the compression, so there is a tradeoff between compression level
and compression time.  The file I/O speed of the computer matters too.  In
fact, in environments with slower I/O, compression level 1 may actually be
faster than no compression (compression level 0).  In environments with high
performance I/O, no compression may be faster than compression level 1.
Higher compression levels (2-9) can yield slightly smaller files at the cost
of longer saving times; they should generally be used only when file size is a
primary concern.  Compression level 1 (the default) gives a good balance
between file size and performance.{p_end}
