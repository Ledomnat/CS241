%option noyywrap
%{
#include <string.h>
int val = 0;
%}
%%
[0-9]+	{    val = atoi(yytext) ; 
	    if (val > 9999){
		printf("Error: Number must be >=0 and <=9999. Your entered number =%d\n", val);
                     } else {
                  	printf("yytext=%s yylval.number=%d\n", yytext, val);
                     } 
       	}

%%

void main(int argc, char **argv)
{
  yylex();
}
