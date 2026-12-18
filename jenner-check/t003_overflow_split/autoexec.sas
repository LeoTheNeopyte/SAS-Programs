options obs=100; /* cap input rows for the captured run */
/* stand-in for the project's db library: a small work-backed dataset with one long character column */
libname db "%sysfunc(pathname(work))";
data db.acm_labs;
  length USUBJID $8 COVAL $580;
  USUBJID="S001"; COVAL=catx(" ", repeat("alpha beta gamma delta ", 12), "end"); output;
  USUBJID="S002"; COVAL="short value"; output;
run;
