
lexer grammar JavaLexer;

PACKAGE    : 'package';
IMPORT     : 'import';
STATIC     : 'static';
CLASS      : 'class';
PUBLIC     : 'public';
PROTECTED  : 'protected';
PRIVATE    : 'private';
ABSTRACT   : 'abstract';
FINAL      : 'final';
EXTENDS    : 'extends';
IMPLEMENTS : 'implements';
RETURN     : 'return';
THROWS : 'throws';
IF         : 'if';
ELSE       : 'else';
THIS       : 'this';
NEW        : 'new';
VOID       : 'void';
TRUE       : 'true';
FALSE      : 'false';
NULL       : 'null';

AT       : '@';
DOT      : '.';
COMMA    : ',';
SEMI     : ';';
LPAREN   : '(';
RPAREN   : ')';
LBRACE   : '{';
RBRACE   : '}';
LBRACK   : '[';
RBRACK   : ']';
ASSIGN   : '=';
PLUS     : '+';
MINUS    : '-';
STAR     : '*';
DIV      : '/';

DecimalLiteral : [0-9]+ '.' [0-9]+;
IntegerLiteral : [0-9]+;

StringLiteral
        : '"' ~'"'* '"'
        | '\'' ~'\''* '\'' ;

Identifier : [a-zA-Z_$] [a-zA-Z0-9_$]*;

LINE_COMMENT  : '//' ~[\r\n]* -> skip;
BLOCK_COMMENT : '/*' .*? '*/' -> skip;

WS : [ \t\r\n]+ -> skip;

