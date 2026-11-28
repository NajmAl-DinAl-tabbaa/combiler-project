parser grammar CssParser;

options { tokenVocab=CssLexer; }

stylesheet
        : (ruleSet | atRule)* EOF ;

ruleSet
        : selectorList declarationBlock ;

selectorList
        : selector (COMMA selector)* ;

selector
        : selectorPart+ ;

selectorPart
        : IDENT
        | DOT IDENT
        | HASH
        | STAR
        | COLON IDENT
        | LBRACKET IDENT (EQUALS (IDENT | STRING))? RBRACKET
        ;

declarationBlock
        : LBRACE declaration* RBRACE ;

declaration
        : IDENT COLON value SEMICOLON? ;

value
        : valuePart+ ;

valuePart
        : IDENT
        | NUMBER
        | DIMENSION
        | PERCENTAGE
        | HASH
        | STRING
        | COMMA
        | function ;

function
        : IDENT LPAREN valuePart* RPAREN ;
atRule
        : AT_KEYWORD atRulePrelude* (SEMICOLON | LBRACE (ruleSet | atRule)* RBRACE) ;

atRulePrelude
        : IDENT
        | NUMBER
        | DIMENSION
        | PERCENTAGE
        | HASH
        | STRING
        | LPAREN
        | RPAREN
        | COLON
        | COMMA
        | DOT
        | STAR
        | LBRACKET
        | RBRACKET
        | EQUALS
        ;
