{smcl}
{* *! version 1.0.0  17jan2021}{...}
{vieweralsosee "[R] fp" "help fp"}{...}
{title:Degrees of freedom for comparing fractional polynomial models}

{pstd}
When {helpb fp} is used to search for the best combination of powers, it
reports a table comparing fractional polynomial models of different degrees.
In this table, the {it:Test df} column does not correspond to the model
degrees of freedom for the individual models but rather to the degrees of
freedom of a test comparing that model with the model with the lowest deviance.
For normal error models, this is the numerator degrees of freedom of a partial
{it:F} test; for other models, it is the degrees of freedom of the
likelihood-ratio chi-squared test.  In either case, the test degrees of
freedom accounts for the two types of parameters that are being estimated
by {cmd:fp}: coefficients and powers.  Because the powers in a fractional
polynomial are chosen from a finite set rather than from the entire real line,
the degrees of freedom defined in this way are approximate and generally yield
somewhat conservative tests
{help j_fp_testdf##RA1994:(Royston and Altman 1994)}.  See
{mansection R fpMethodsandformulas:Methods and formulas} in
{bf:[R] fp} for further details.


{title:Reference}

{marker RA1994}{...}
{phang}
Royston, P., and D. G. Altman. 1994.
Regression using fractional polynomials of continuous covariates: Parsimonious
parametric modelling. 
{it:Applied Statistics} 43: 429–467.
{p_end}
