{smcl}
{* *! version 1.1.0  17mar2023}{...}
{bf:Example path diagrams from}
{bf:[SEM] Stata Structural Equation Modeling Reference Manual}
{hline}
{p 0 0}Click on {bf:{stata " ":SEM}} at the right below to open a path diagram
or on {bf:{stata " ":SEM/dta}} to open a diagram and the associated dataset.
Clicking on the example number on the left below opens the PDF documentation
for the associated examples.  Requires web access.{p_end}
{hline}

{p 0 4}
{space 71}Diagram{p_end}
{p 0 4}
{space 62}Diagram{space 2}and data{p_end}
{hline}
{p 0 4}
{findalias semsfmm}{space 3}Single-factor measurement model
	  {space 12}{bf:{stata "webgetsem sem_1fmm":SEM}}
	  {space  5}{bf:{stata "webgetsem sem_1fmm sem_1fmm":SEM/dta}}{p_end}
{p 0 4}
{findalias semssd}{space 3}Creating a dataset from published
	  {space  10}{it:no new diagrams}{p_end}
{col 21}covariances
{p 0 4}
{findalias semtfmm}{space 3}Two-factor measurement model
	  {space 15}{bf:{stata "webgetsem sem_2fmm":SEM}}
	  {space  5}{bf:{stata "webgetsem sem_2fmm sem_2fmm":SEM/dta}}{p_end}
{p 0 4}
{findalias semgof}{space 3}Goodness-of-fit statistics
	  {space 17}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semmindices}{space 3}Modification indices
	  {space 23}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semreg}{space 3}Linear regression
	  {space 26}{bf:{stata "webgetsem sem_regress":SEM}}
	  {space  5}{bf:{stata "webgetsem sem_regress autowt2":SEM/dta}}{p_end}
{p 0 4}
{findalias semnrsm}{space 3}Nonrecursive structural model
	  {space 14}{bf:{stata "webgetsem sem_sm1":SEM}}
	  {space  5}{bf:{stata "webgetsem sem_sm1 sem_sm1":SEM/dta}}{p_end}
{p 0 4}
{findalias sembequal}{space 3}Testing that and constraining coefficients
	  {space  1}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semmc}{space 3}Structural model with measurement component
	  {space  0}{bf:{stata "webgetsem sem_sm2":SEM}}
	  {space  5}{bf:{stata "webgetsem sem_sm2 sem_sm2":SEM/dta}}{p_end}
{p 0 4}
{findalias semmimic}{space 2}MIMIC model
	 {space 32}{bf:{stata "webgetsem sem_mimic1":SEM}}
	 {space  5}{bf:{stata "webgetsem sem_mimic1 sem_mimic1":SEM/dta}}{p_end}
{p 0 4}
{findalias semframework}{space 2}estat framework
	  {space 28}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semsureg}{space 2}Seemingly unrelated regression
	  {space 13}{bf:{stata "webgetsem sem_sureg":SEM}}
	  {space  5}{bf:{stata "webgetsem sem_sureg auto":SEM/dta}}{p_end}
{p 0 4}
{findalias semeqtest}{space 2}Equation-level Wald test
	  {space 19}{it:no new diagrams}{p_end}
{p 0 4}
{findalias sempredict}{space 2}Predicted values
	  {space 27}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semhcfa}{space 2}Higher-order CFA
	  {space 27}{bf:{stata "webgetsem sem_hcfa1":SEM}}
	  {space 5}{bf:{stata "webgetsem sem_hcfa1 sem_hcfa1":SEM/dta}}{p_end}
{p 0 4}
{findalias semcorr}{space 2}Correlation
	  {space 32}{bf:{stata "webgetsem sem_corr":SEM}}
	  {space 5}{bf:{stata "webgetsem sem_corr census13":SEM/dta}}{p_end}
{p 0 4}
{findalias semcu}{space 2}Correlated uniqueness model
	  {space 16}{bf:{stata "webgetsem sem_cu1":SEM}}
	  {space 5}{bf:{stata "webgetsem sem_cu1 sem_cu1":SEM/dta}}{p_end}
{p 0 4}
{findalias semlgm}{space 2}Latent growth model
	  {space 24}{bf:{stata "webgetsem sem_lcm":SEM}}
	  {space 5}{bf:{stata "webgetsem sem_lcm sem_lcm":SEM/dta}}{p_end}
{p 0 4}
{findalias semssdg}{space 2}Creating multiple-group summary statistics
	  {space 1}{it:no new diagrams}{p_end}
{col 21}data
{p 0 4}
{findalias semtfmmg}{space 2}Two-factor measurement model by group
	  {space 6}{bf:{stata "webgetsem sem_2fmmby":SEM}}
	  {space 5}{bf:{stata "webgetsem sem_2fmmby sem_2fmmby":SEM/dta}}{p_end}
{p 0 4}
{findalias semggof}{space 2}Group-level goodness of fit
	  {space 16}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semginv}{space 2}Testing parameter equality across groups
	  {space 3}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semcnsg}{space 2}Specifying parameter constraints across
	  {space  4}{it:no new diagrams}{p_end}
{col 21}groups
{p 0 4}
{findalias semrel}{space 2}Reliability
	  {space 32}{it:no new diagrams}{p_end}
{p 0 4}
{findalias semssdbuild}{space 2}Creating summary statistics data from raw
	  {space  2}{it:no new diagrams}{p_end}
{col 21}data
{p 0 4}
{findalias semmlmv}{space 2}Fitting a model using data missing at
	  {space  6}{bf:{stata "webgetsem cfa_missing":SEM}}
	  {space  5}{bf:{stata "webgetsem cfa_missing cfa_missing":SEM/dta}}{p_end}
{col 21}random
{p 0 4}
{findalias gsemsfmm}{space 1}Single-factor measurement model
          {space  12}{bf:{stata "webgetsem gsem_1fmm":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_1fmm gsem_1fmm":SEM/dta}}{p_end}
{col 21}(generalized response)
{p 0 4}
{findalias gsemoirt}{space 1}One-parameter logistic IRT (Rasch) model
          {space  3}{bf:{stata "webgetsem gsem_irt1":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_irt1 gsem_cfa":SEM/dta}}{p_end}
{p 0 4}
{space 18}1PL IRT model, variance constrained to {cmd:1}
          {space  3}{bf:{stata "webgetsem gsem_irt2":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_irt2 gsem_cfa":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemtirt}{space 1}Two-parameter logistic IRT model
          {space  11}{bf:{stata "webgetsem gsem_irt3":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_irt3 gsem_cfa":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemcfam}{space 1}Two-level measurement model (multilevel,
          {space  3}{bf:{stata "webgetsem gsem_mlcfa2":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_mlcfa2 gsem_cfa":SEM/dta}}{p_end}
{col 21}generalize response)
{p 0 4}
{findalias gsemtfmm}{space 1}Two-factor measurement model
          {space  15}{bf:{stata "webgetsem gsem_2fmm":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_2fmm gsem_cfa":SEM/dta}}{p_end}
{col 21}(generalized response)
{p 0 4}
{findalias gsemsem}{space 1}Full structural equation model
          {space  13}{bf:{stata "webgetsem gsem_sem":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_sem gsem_cfa":SEM/dta}}{p_end}
{col 21}(generalized response)
{p 0 4}
{findalias gsemlogit}{space 1}Logistic regression
          {space  24}{bf:{stata "webgetsem gsem_logit":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_logit gsem_lbw":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemcombined}{space 1}Combined models (generalized responses)
          {space  4}{bf:{stata "webgetsem gsem_comb":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_comb gsem_lbw":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemoprobit}{space 1}Ordered probit
          {space  29}{bf:{stata "webgetsem gsem_oprobit":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_oprobit gsem_issp93":SEM/dta}}{p_end}
{p 0 4}
{space 18}Ordered logistic
          {space  27}{bf:{stata "webgetsem gsem_ologit":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_ologit gsem_issp93":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemmimic}{space 1}MIMIC model (generalized response)
          {space  9}{bf:{stata "webgetsem gsem_mimic":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_mimic gsem_issp93":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemmlogit}{space 1}Multinomial logistic regression
          {space  12}{bf:{stata "webgetsem gsem_mlogit1":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_mlogit1 gsem_sysdsn1":SEM/dta}}{p_end}
{p 0 4}
{space 18}Multinomial logistic model with constraints
          {space  0}{bf:{stata "webgetsem sem_mlogit2":SEM}}
          {space  5}{bf:{stata "webgetsem sem_mlogit2 gsem_sysdsn1":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemmris}{space 1}Random-intercept model
          {space  21}{bf:{stata "webgetsem gsem_rint":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_rint gsem_nlsy":SEM/dta}}{p_end}
{p 0 4}
{space 18}Random-slope model
          {space  25}{bf:{stata "webgetsem gsem_rslope":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_rslope gsem_nlsy":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemtlevel}{space 1}Three-level model (generalized response)
          {space  3}{bf:{stata "webgetsem gsem_3lev":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_3lev gsem_melanoma":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemcross}{space 1}Crossed-effects model
          {space  22}{bf:{stata "webgetsem gsem_cross":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_cross gsem_fifeschool":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemtmlogit}{space 1}Multinomial logistic, shared random effects
          {space  0}{bf:{stata "webgetsem gsem_mlmlogit1":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_mlmlogit1 gsem_lineup":SEM/dta}}{p_end}
{p 0 4}
{space 18}Multinomial logistic, separate random
          {space  6}{bf:{stata "webgetsem gsem_mlmlogit2":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_mlmlogit2 gsem_lineup":SEM/dta}}{p_end}
{col 21}effects
{p 0 4}
{findalias gsemmediation}{space 1}One-level mediation model
          {space  18}{bf:{stata "webgetsem sem_med":SEM}}
          {space  5}{bf:{stata "webgetsem sem_med gsem_multmed":SEM/dta}}{p_end}
{p 0 4}
{space 18}Two-level mediation model
          {space  18}{bf:{stata "webgetsem gsem_mlmed":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_mlmed gsem_multmed":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemtobit}{space 1}Tobit regression
          {space  27}{bf:{stata "webgetsem gsem_tobit":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_tobit auto":SEM/dta}*}{p_end}
{p 0 4}
{findalias gsemintreg}{space 1}Interval regression
          {space  24}{bf:{stata "webgetsem gsem_intreg":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_intreg intregxmpl":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemsel}{space 1}Heckman selection model
          {space  20}{bf:{stata "webgetsem gsem_select":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_select gsem_multmed":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemtreat}{space 1}Endogenous treatment-effects model
          {space  9}{bf:{stata "webgetsem gsem_treat":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_treat gsem_union3":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemexp}{space 1}Exponential survival model
          {space  17}{bf:{stata "webgetsem gsem_exp":SEM}}
          {space  5}{bf:{stata "webgetsem gsem_exp gsem_kva":SEM/dta}}{p_end}
{p 0 4}
{findalias gsemllog}{space 1}Loglogistic survival model
          {space  17}{bf:{stata "webgetsem gsem_llog":SEM}}
          {space 5}{bf:{stata "webgetsem gsem_llog gsem_diet":SEM/dta}*}{p_end}
{col 21}with censored and truncated data
{p 0 4}
{findalias gsemgrp}{space 1}Multiple-group Weibull survival model
          {space 6}{bf:{stata "webgetsem gsem_grp":SEM}}
          {space 5}{bf:{stata "webgetsem gsem_grp gsem_cancer":SEM/dta}}{p_end}
{hline}
{bf:*} Additional commands may be needed to modify the diagram; see the
documentation for details.
