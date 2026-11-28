
parser grammar JavaParser;

options {
    tokenVocab = JavaLexer;
}

compilationUnit
    : packageDeclaration? importDeclaration* classDeclaration* EOF
    ;

packageDeclaration
    : PACKAGE qualifiedName SEMI
    ;

importDeclaration
    : IMPORT STATIC? qualifiedName (DOT STAR)? SEMI
    ;

classDeclaration
    : annotation*
      (PUBLIC | PROTECTED | PRIVATE)?
      (ABSTRACT | FINAL)?
      CLASS Identifier
      (EXTENDS typeType)?
      (IMPLEMENTS typeList)?
      LBRACE classBodyDeclaration* RBRACE
    ;

classBodyDeclaration
    : fieldDeclaration
    | methodDeclaration
    | constructorDeclaration
    | SEMI
    ;

fieldDeclaration
    : annotation*
      (PUBLIC | PROTECTED | PRIVATE)?
      (STATIC | FINAL)*
      typeType variableDeclarators SEMI
    ;

methodDeclaration
    : annotation*
      (PUBLIC | PROTECTED | PRIVATE)?
      (STATIC | FINAL | ABSTRACT)*
      typeTypeOrVoid
      Identifier
      LPAREN formalParameters? RPAREN
      (THROWS qualifiedNameList)?
      methodBody
    ;

constructorDeclaration
    : annotation*
      (PUBLIC | PROTECTED | PRIVATE)?
      Identifier
      LPAREN formalParameters? RPAREN
      methodBody
    ;

methodBody
    : block
    | SEMI
    ;

block
    : LBRACE statement* RBRACE
    ;

statement
    : localVariableDeclaration SEMI
    | returnStatement
    | expressionStatement
    | block
    | ifStatement
    | SEMI
    ;

localVariableDeclaration
    : typeType variableDeclarators
    ;

returnStatement
    : RETURN expression? SEMI
    ;

expressionStatement
    : expression SEMI
    ;

ifStatement
    : IF LPAREN expression RPAREN statement (ELSE statement)?
    ;

variableDeclarators
    : variableDeclarator (COMMA variableDeclarator)*
    ;

variableDeclarator
    : Identifier (ASSIGN expression)?
    ;

formalParameters
    : formalParameter (COMMA formalParameter)*
    ;

formalParameter
    : annotation* typeType Identifier
    ;

annotation
    : AT qualifiedName (LPAREN elementValuePairs? RPAREN)?
    ;

elementValuePairs
    : elementValuePair (COMMA elementValuePair)*
    ;

elementValuePair
    : Identifier ASSIGN expression
    ;

expression
    : primary
      (DOT Identifier
      | arguments
      | (PLUS | MINUS | STAR | DIV) primary
      )*
    ;

primary
    : Identifier
    | literal
    | THIS
    | NEW typeType arguments
    | LPAREN expression RPAREN
    ;

arguments
    : LPAREN expressionList? RPAREN
    ;

expressionList
    : expression (COMMA expression)*
    ;

typeTypeOrVoid
    : typeType
    | VOID
    ;

typeType
    : qualifiedName (LBRACK RBRACK)*
    ;

typeList
    : typeType (COMMA typeType)*
    ;

qualifiedNameList
    : qualifiedName (COMMA qualifiedName)*
    ;

qualifiedName
    : Identifier (DOT Identifier)*
    ;

literal
    : IntegerLiteral
    | DecimalLiteral
    | StringLiteral
    | TRUE
    | FALSE
    | NULL
    ;

