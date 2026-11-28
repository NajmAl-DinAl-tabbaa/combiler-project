
import org.antlr.v4.runtime.*;
import org.antlr.v4.runtime.tree.*;
import java.nio.file.Paths;

public class JavaParserTest {

    public static void main(String[] args) throws Exception {

        CharStream input = CharStreams.fromPath(
                Paths.get("src/main/java/com/simplestore/simplestore/config/FileStorageConfig.java")
        );

        JavaLexer lexer = new JavaLexer(input);

        CommonTokenStream tokens = new CommonTokenStream(lexer);

        JavaParser parser = new JavaParser(tokens);

        ParseTree tree = parser.compilationUnit();

        System.out.println("\n===== JAVA PARSE TREE =====");
        System.out.println(tree.toStringTree(parser));

        if (parser.getNumberOfSyntaxErrors() == 0) {
            System.out.println("\nJava Parsing completed successfully!");
        } else {
            System.out.println("\nJava Parsing failed!");
        }
    }
}
