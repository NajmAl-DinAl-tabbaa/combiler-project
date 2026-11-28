
import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.tree.*;
import java.nio.file.Paths;

public class CssParserTest {

    public static void main(String[] args) throws Exception {

        CharStream input = CharStreams.fromPath(
                Paths.get("src/main/resources/static/css/style.css")
        );

        CssLexer lexer = new CssLexer(input);

        CommonTokenStream tokens = new CommonTokenStream(lexer);

        CssParser parser = new CssParser(tokens);

        ParseTree tree = parser.stylesheet();

        System.out.println("\n===== CSS PARSE TREE =====");
        System.out.println(tree.toStringTree(parser));

        if (parser.getNumberOfSyntaxErrors() == 0) {
            System.out.println("\nCSS Parsing completed successfully!");
        } else {
            System.out.println("\nCSS Parsing failed!");
        }
    }
}
