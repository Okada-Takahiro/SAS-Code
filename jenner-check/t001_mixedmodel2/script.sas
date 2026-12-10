*Import;
	%web_drop_table(WORK.D010);
	PROC CONTENTS DATA=WORK.D010; RUN;
	%web_open_table(WORK.D010);
	

*pi,sin;	
	data sincos; set WORK.D010;
		pi=atan(1)*4;
		sin = sin(2*pi*('t.s.'n/0.02));
		cos = cos(2*pi*('t.s.'n/0.02));
		MFD = 'Max_Flux_Density'n*0.1;
	run;


*MIXED;
	ods noproctitle;
	ods graphics / imagemap=on;

	proc mixed data=WORK.SINCOS method=ml noclprint noitprint covtest plots(maxpoints=none);
		class Number_Of_Determination Determination_Day;
		model 'N1.I.A.'n= Max_Flux_Density*sin / solution ddfm=bw outp=work.Mixed_pred;
		random Intercept / subject=Number_Of_Determination gcorr;
		random intercept / subject=Determination_Day gcorr;
	run;
	

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sort data=WORK.MIXED_PRED out=_SeriesPlotTaskData;
	by 't.s.'n;
run;

proc sgplot data=_SeriesPlotTaskData;
	series x='t.s.'n y='N1.I.A.'n /;
	series x='t.s.'n y=Pred /;	
	xaxis grid;
	yaxis grid;
run;

ods graphics / reset;

proc datasets library=WORK noprint;
	delete _SeriesPlotTaskData;
	run;


*MIXED2;
	ods noproctitle;
	ods graphics / imagemap=on;
	proc mixed data=WORK.SINCOS method=ml noclprint noitprint covtest plots(maxpoints=none);
		class Number_Of_Determination Determination_Day;
		model 'N1.I.A.'n= Max_Flux_Density*sin cos / solution ddfm=bw outp=work.Mixed_pred2;
		random Intercept / subject=Number_Of_Determination gcorr;
		random intercept / subject=Determination_Day gcorr;
	run;
	

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sort data=WORK.MIXED_PRED2 out=_SeriesPlotTaskData;
	by 't.s.'n;
run;

proc sgplot data=_SeriesPlotTaskData;
	series x='t.s.'n y='N1.I.A.'n /;
	series x='t.s.'n y=Pred /;	
	xaxis grid;
	yaxis grid;
run;

ods graphics / reset;

proc datasets library=WORK noprint;
	delete _SeriesPlotTaskData;
	run;



