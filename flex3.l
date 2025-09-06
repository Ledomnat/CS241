%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
#include "parser.tab.h"
int val = 0;
extern int yylineno;  // ตัวแปรนี้จะเก็บหมายเลขบรรทัดที่ flex อ่าน
void yyerror(char *s);  // ประกาศฟังก์ชัน yyerror
%}
%%
[0-9]+	{    val = atoi(yytext) ; 
	    if (val > 9999){
		char error_msg[100];
		 snprintf(error_msg, sizeof(error_msg), "Error: Number %d at line %d must be <= 9999.", val, yylineno);	
		yyerror(error_msg);  // เรียกใช้ yyerror เพื่อแสดงข้อผิดพลาดจาก flex
		return 0;  // ไม่คืนค่าให้กับ parser หากเกิดข้อผิดพลาด
                     } else {
                  	printf("yytext=%s yylval.number=%d\n", yytext, val);
           		yylval.number = val ;
		return NUM ;
                     } 
       	}
";"  {return SEMICOLON ;}  

%%