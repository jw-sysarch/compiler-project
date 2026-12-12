/****************************************************/
/* File: cminus.l                                   */
/* Lex specification for C-Minus                    */
/* Compiler Construction: Principles and Practice   */
/* Kenneth C. Louden                                */
/****************************************************/

%{
#include "globals.h"
#include "util.h"
#include "scan.h"
char tokenString[MAXTOKENLEN + 1];
%}

%option noyywrap noinput nounput never-interactive nodefault
%x COMMENT

digit       [0-9]
number      {digit}+
letter      [a-zA-Z]
identifier  {letter}({letter}|{digit})*
newline     \n
whitespace  [ \t]+

%%

"int"             { return INT; }
"void"            { return VOID; }
"if"              { return IF; }
"else"            { return ELSE; }
"while"           { return WHILE; }
"return"          { return RETURN; }
{identifier}      { return ID; }
{number}          { return NUM; }

"=="              { return EQ; }
"!="              { return NE; }
"<="              { return LE; }
">="              { return GE; }
"="               { return ASSIGN; }
"<"               { return LT; }
">"               { return GT; }
"+"               { return PLUS; }
"-"               { return MINUS; }
"*"               { return TIMES; }
"/"               { return OVER; }
"("               { return LPAREN; }
")"               { return RPAREN; }
"{"               { return LBRACE; }
"}"               { return RBRACE; }
"["               { return LBRACKET; }
"]"               { return RBRACKET; }
";"               { return SEMI; }
","               { return COMMA; }

"/*"              { BEGIN(COMMENT); }
<COMMENT>"*/"     { BEGIN(INITIAL); }
<COMMENT>{newline} { lineno++; }
<COMMENT>[^*\n]+   { /* skip comment text */ }
<COMMENT>"*"      { /* skip an asterisk inside a comment */ }
{newline}         { lineno++; }
{whitespace}      { /* skip whitespace */ }
<<EOF>>           { return ENDFILE; }
.                 { return ERROR; }

%%

TokenType getToken(void)
{ static int firstTime = TRUE;
  TokenType currentToken;
  if (firstTime)
  { firstTime = FALSE;
    lineno++;
    yyin = source;
    yyout = listing;
  }
  currentToken = yylex();
  if (currentToken == ENDFILE) {
    tokenString[0] = '\0';
  } else {
    strncpy(tokenString, yytext, MAXTOKENLEN);
    tokenString[MAXTOKENLEN] = '\0';
  }
  if (TraceScan) {
    fprintf(listing,"\t%d: ",lineno);
    printToken(currentToken,tokenString);
  }
  return currentToken;
}

