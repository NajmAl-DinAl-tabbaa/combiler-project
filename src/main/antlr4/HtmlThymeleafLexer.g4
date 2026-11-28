lexer grammar HtmlThymeleafLexer;

DOCTYPE
        : '<!DOCTYPE' .*? '>' ;

HTML_COMMENT
        : '<!--' .*? '-->' ;

TAG_CLOSE_OPEN
        : '</' -> pushMode(TAG_MODE) ;

TAG_OPEN
        : '<' -> pushMode(TAG_MODE) ;

TEXT
        : ~'<' + ;

mode TAG_MODE;

TAG_CLOSE
        : '>' -> popMode ;

SELF_CLOSE
        : '/>' -> popMode ;

EQUALS
        : '=' ;

STRING
        : '"' ~'"'* '"'
        | '\'' ~'\''* '\'' ;

NAME
        : [a-zA-Z_:] [a-zA-Z0-9_.:-]* ;

TAG_WS
        : [ \t\r\n]+ -> skip ;