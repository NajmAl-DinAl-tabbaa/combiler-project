
import org.antlr.v4.runtime.*;
import java.nio.file.Paths;

public class CssLexerTest {

    public static void main(String[] args) throws Exception {

        CharStream input = CharStreams.fromPath(
                Paths.get("src/main/resources/static/css/style.css")
        );

        CssLexer lexer = new CssLexer(input);

        Token token;

        while ((token = lexer.nextToken()).getType() != Token.EOF) {

            if (token.getChannel() == Token.DEFAULT_CHANNEL) {

                String tokenName = lexer.getVocabulary()
                        .getSymbolicName(token.getType());

                System.out.printf(
                        "%-20s | %s%n",
                        tokenName,
                        token.getText()
                );
            }
        }
    }
}
