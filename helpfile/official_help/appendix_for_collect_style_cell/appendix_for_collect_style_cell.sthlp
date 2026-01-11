{smcl}
{* *! version 1.0.3  15mar2022}{...}
{vieweralsosee "[TABLES] Appendix" "mansection TABLES Appendix"}{...}
{vieweralsosee "" "--"}{...}
{vieweralsosee "[TABLES] collect style cell" "help collect style cell"}{...}
{vieweralsosee "[TABLES] collect style notes" "help collect style notes"}{...}
{vieweralsosee "[TABLES] collect style title" "help collect style title"}{...}
{viewerjumpto "Description" "appendix_for_collect_style_cell##description"}{...}
{viewerjumpto "Border patterns" "appendix_for_collect_style_cell##Border_patterns"}{...}
{viewerjumpto "Diagonal border patterns" "appendix_for_collect_style_cell##Diagonal_border_patterns"}{...}
{viewerjumpto "Colors" "appendix_for_collect_style_cell##Colors"}{...}
{viewerjumpto "Shading patterns" "appendix_for_collect_style_cell##Shading_patterns"}{...}
{viewerjumpto "Underline patterns" "appendix_for_collect_style_cell##Underline_patterns"}{...}
{p2colset 1 22 24 2}{...}
{p2col:{bf:[TABLES] Appendix} {hline 2}}Appendix{p_end}
{p2col:}({mansection TABLES Appendix:View complete PDF manual entry}){p_end}
{p2colreset}{...}


{marker description}{...}
{title:Description}

{pstd}
This is the appendix for {cmd:collect style cell}, {cmd:collect style notes},
and {cmd:collect style title}.


{marker Border_patterns}{...}
{marker bpattern}{...}
{title:Border patterns}

         {it:bpattern} 
	{hline 25}
         {cmd:nil}
         {cmd:single}
         {cmd:thick}
         {cmd:double}
         {cmd:dotted}
         {cmd:dashed}
         {cmd:dotDash}
         {cmd:dotDotDash}
         {cmd:triple}
         {cmd:thinThickSmallGap}
         {cmd:thickThinSmallGap}
         {cmd:thinThickThinSmallGap}
         {cmd:thinThickMediumGap}
         {cmd:thickThinMediumGap}
         {cmd:thinThickThinMediumGap}
         {cmd:thinThickLargeGap}
         {cmd:thickThinLargeGap}
         {cmd:thinThickThinLargeGap}
         {cmd:wave}
         {cmd:doubleWave}
         {cmd:dashSmallGap}
         {cmd:dashDotStroked}
         {cmd:threeDEmboss}
         {cmd:threeDEngrave}
         {cmd:outset}
         {cmd:inset}
        {hline 25}


{marker Diagonal_border_patterns}{...}
{marker dbpattern}{...}
{title:Diagonal border patterns}

         {it:dbpattern} 
	{hline 25}
         {cmd:none}
         {cmd:thin}
         {cmd:medium}
         {cmd:dashed}
         {cmd:dotted}
         {cmd:thick}
         {cmd:double}
         {cmd:hair}
         {cmd:medium_dashed}
         {cmd:dash_dot}
         {cmd:medium_dash_dot}
         {cmd:dash_dot_dot}
         {cmd:medium_dash_dot_dot}
         {cmd:slant_dash_dot}
        {hline 25}


{marker Colors}{...}
{marker colors}{...}
{title:Colors}

         {it:color}, {it:bgcolor}, {it:fgcolor}, {it:bcolor}
        {hline 52}
	 {cmd}aliceblue       ghostwhite            navajowhite
	 antiquewhite    gold                  navy
	 aqua            goldenrod             oldlace
	 aquamarine      gray                  olive
	 azure           green                 olivedrab
	 beige           greenyellow           orange
	 bisque          honeydew              orangered
	 black           hotpink               orchid
	 blanchedalmond  indianred             palegoldenrod
	 blue            indigo                palegreen
	 blueviolet      ivory                 paleturquoise
	 brown           khaki                 palevioletred
	 burlywood       lavender              papayawhip
	 cadetblue       lavenderblush         peachpuff
	 chartreuse      lawngreen             peru
	 chocolate       lemonchiffon          pink
	 coral           lightblue             plum
	 cornflowerblue  lightcoral            powderblue
	 cornsilk        lightcyan             purple
	 crimson         lightgoldenrodyellow  red
	 cyan            lightgray             rosybrown
	 darkblue        lightgreen            royalblue
	 darkcyan        lightpink             saddlebrown
	 darkgoldenrod   lightsalmon           salmon
	 darkgray        lightseagreen         sandybrown
	 darkgreen       lightskyblue          seagreen
	 darkkhaki       lightslategray        seashell
	 darkmagenta     lightsteelblue        sienna
	 darkolivegreen  lightyellow           silver
	 darkorange      lime                  skyblue
	 darkorchid      limegreen             slateblue
	 darkred         linen                 slategray
	 darksalmon      magenta               snow
	 darkseagreen    maroon                springgreen
	 darkslateblue   mediumaquamarine      steelblue
	 darkslategray   mediumblue            tan
	 darkturquoise   mediumorchid          teal
	 darkviolet      mediumpurple          thistle
	 deeppink        mediumseagreen        tomato
	 deepskyblue     mediumslateblue       turquoise
	 dimgray         mediumspringgreen     violet
	 dodgerblue      mediumturquoise       wheat
	 firebrick       mediumvioletred       white
	 floralwhite     midnightblue          whitesmoke
	 forestgreen     mintcream             yellow
	 fuchsia         mistyrose             yellowgreen
	 gainsboro       moccasin{txt}
        {hline 52}

{pstd}
Use {cmd:nil} or {cmd:none} to remove a previously specified color.

{marker Shading_patterns}{...}
{marker app_fpattern}{...}
{title:Shading patterns}

         {it:fpattern} 
	{hline 25}
	 {cmd:nil}
	 {cmd:clear}
	 {cmd:solid}
	 {cmd:horzStripe}
	 {cmd:vertStripe}
	 {cmd:reverseDiagStripe}
	 {cmd:diagStripe}
	 {cmd:horzCross}
	 {cmd:diagCross}
	 {cmd:thinHorzStripe}
	 {cmd:thinVertStripe}
	 {cmd:thinReverseDiagStripe}
	 {cmd:thinDiagStripe}
	 {cmd:thinHorzCross}
	 {cmd:thinDiagCross}
	 {cmd:pct5}
	 {cmd:pct10}
	 {cmd:pct12}
	 {cmd:pct15}
	 {cmd:pct20}
	 {cmd:pct25}
	 {cmd:pct30}
	 {cmd:pct35}
	 {cmd:pct37}
	 {cmd:pct40}
	 {cmd:pct45}
	 {cmd:pct50}
	 {cmd:pct55}
	 {cmd:pct60}
	 {cmd:pct62}
	 {cmd:pct65}
	 {cmd:pct70}
	 {cmd:pct75}
	 {cmd:pct80}
	 {cmd:pct85}
	 {cmd:pct87}
	 {cmd:pct90}
	 {cmd:pct95}
        {hline 25}


{marker Underline_patterns}{...}
{marker upattern}{...}
{title:Underline patterns}

         {it:upattern} 
	{hline 25}
	 {cmd:none}
	 {cmd:single}
	 {cmd:words}
	 {cmd:double}
	 {cmd:thick}
	 {cmd:dotted}
	 {cmd:dottedHeavy}
	 {cmd:dash}
	 {cmd:dashedHeavy}
	 {cmd:dashLong}
	 {cmd:dashLongHeavy}
	 {cmd:dotDash}
	 {cmd:dashDotHeavy}
	 {cmd:dotDotDash}
	 {cmd:dashDotDotHeavy}
	 {cmd:wave}
	 {cmd:wavyHeavy}
	 {cmd:wavyDouble}
        {hline 25}
{p2colreset}{...}	
