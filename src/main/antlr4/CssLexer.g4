
lexer grammar CssLexer;

COMMENT
        : '/*' .*? '*/' -> channel(HIDDEN) ;

WS
        : [ \t\r\n]+ -> channel(HIDDEN) ;

AT_KEYWORD
        : '@' IDENT_START IDENT_CHAR* ;

STRING
        : '"' ~["]* '"'
        | '\'' ~[']* '\'' ;

HASH
        : '#' [a-zA-Z0-9_-]+ ;

DIMENSION
        : NUMBER_FRAGMENT IDENT_START IDENT_CHAR* ;

PERCENTAGE
        : NUMBER_FRAGMENT '%' ;

NUMBER
        : NUMBER_FRAGMENT ;

IDENT
        : IDENT_START IDENT_CHAR* ;

LBRACE
        : '{' ;

RBRACE
        : '}' ;

COLON
        : ':' ;

EQUALS
        : '=' ;

SEMICOLON
        : ';' ;

COMMA
        : ',' ;

LPAREN
        : '(' ;

RPAREN
        : ')' ;

LBRACKET
        : '[' ;

RBRACKET
        : ']' ;

DOT
        : '.' ;

STAR
        : '*' ;

DELIM
        : . ;

fragment NUMBER_FRAGMENT
        : '-'? ([0-9]+ ('.' [0-9]+)? | '.' [0-9]+) ;

fragment IDENT_START
        : [a-zA-Z_]
        | '-'
        ;

fragment IDENT_CHAR
        : [a-zA-Z0-9_-]
        ;
