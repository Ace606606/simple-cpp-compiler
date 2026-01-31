%{
#include "parser.tab.h"
#include <cstdlib>
%}

%%
[0-9]+      { yylval = atoi(yytext); return NUMBER; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MULT; }
"/"         { return DIV; }
"("         { return '('; }
")"         { return ')'; }
"\n"        { return END; }
[ \t]       { /* пропуск пробелов */ }
.           { return yytext[0]; }
%%

int yywrap() { return 1; }