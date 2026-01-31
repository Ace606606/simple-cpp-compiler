%{
#include <iostream>
#include <string>

void yyerror(const char *s);
extern int yylex();
%}

%token NUMBER PLUS MINUS MULT DIV END

%left PLUS MINUS
%left MULT DIV

%%
input:
    | input line
    ;

line:
    exp END { std::cout << "Результат: " << $1 << std::endl; }
    ;

exp:
    NUMBER          { $$ = $1; }
    | exp PLUS exp  { $$ = $1 + $3; }
    | exp MINUS exp { $$ = $1 - $3; }
    | exp MULT exp  { $$ = $1 * $3; }
    | exp DIV exp   { if($3 == 0) yyerror("Деление на ноль!"); else $$ = $1 / $3; }
    | '(' exp ')'   { $$ = $2; }
    ;
%%

void yyerror(const char *s) {
    std::cerr << "Ошибка: " << s << std::endl;
}

int main() {
    std::cout << "Введите выражение (например, 2 + 2 * 2) и нажмите Enter:" << std::endl;
    return yyparse();
}