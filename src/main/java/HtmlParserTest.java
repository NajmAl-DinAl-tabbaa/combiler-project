import org.antlr.v4.runtime.*;
import java.nio.file.*;
import org.antlr.v4.runtime.tree.ParseTree;
public class HtmlParserTest {

    public static void main(String[] args) throws Exception {

        Path htmlPath = Paths.get("src/main/resources/templates/products.html");
        CharStream input = CharStreams.fromPath(htmlPath);
        // Create Lexer
        HtmlThymeleafLexer lexer = new HtmlThymeleafLexer(input);

// Create Token Stream
        CommonTokenStream tokens = new CommonTokenStream(lexer);

        tokens.fill();

        for (Token token : tokens.getTokens()) {
            System.out.printf(
                    "%-20s | %s%n",
                    lexer.getVocabulary().getSymbolicName(token.getType()),
                    token.getText()
            );
        }

        tokens.seek(0);

// Create Parser
        HtmlThymeleafParser parser = new HtmlThymeleafParser(tokens);

// Start parsing
        ParseTree tree = parser.document();

        System.out.println("\n===== PARSE TREE =====");
        System.out.println(tree.toStringTree(parser));
// Check parsing result
        if (parser.getNumberOfSyntaxErrors() == 0) {
            System.out.println("HTML Parsing completed successfully!");
        } else {
            System.out.println("HTML Parsing failed!");
        }
    }

}
