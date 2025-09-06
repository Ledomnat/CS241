%{
#include <stdio.h>
#include <stdlib.h>
extern int yylineno;  // รวม yylineno เพื่อให้สามารถใช้ใน parser ได้
int yylex();
void yyerror(char *s);
%}

%token NUM SEMICOLON
%type <number> NUM
%union{
    char name[20];
    int number;
}

%start prog /*start symbol for the grammar*/

%%
prog: stmts;

stmts:
    | stmt SEMICOLON stmts;

stmt:
    NUM { printf("That is a number: %d\n", yylval.number); }
    ;
%%

void yyerror(char *s) {
    printf("Syntax Error: %s\n", s);  // แสดงข้อผิดพลาดจาก flex ผ่าน yyerror
}

int main(){
    yyparse();
    return 0;
}