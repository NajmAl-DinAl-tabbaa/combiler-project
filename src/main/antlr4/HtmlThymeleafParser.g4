parser grammar HtmlThymeleafParser;

options { tokenVocab=HtmlThymeleafLexer; }

document
        : DOCTYPE? element* EOF ;



attribute
        : NAME (EQUALS STRING)? ;



element
        : TAG_OPEN name=NAME attribute* TAG_CLOSE
          (
              {java.util.Arrays.asList(
                  "area", "base", "br", "col", "embed",
                  "hr", "img", "input", "link", "meta",
                  "param", "source", "track", "wbr"
              ).contains($name.text)}?
          | element* TAG_CLOSE_OPEN closeName=NAME TAG_CLOSE
          )
        | TAG_OPEN NAME attribute* SELF_CLOSE
        | TEXT
        | HTML_COMMENT
        ;