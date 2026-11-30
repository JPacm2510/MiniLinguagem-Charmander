import java.io.BufferedReader;
import java.io.FileReader;
import java.io.InputStreamReader;
import java.io.StringReader;

public class Main {
    public static void main(String[] args) {
        try {
            BufferedReader reader;
            if (args.length > 0) {
                reader = new BufferedReader(new FileReader(args[0]));
            } else {
                reader = new BufferedReader(new InputStreamReader(System.in));
                System.out.println("Digite o programa Charmander. Digite 'fim' em uma linha separada para analisar:");
            }

            StringBuilder source = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null && !line.equalsIgnoreCase("fim"))
                source.append(line).append('\n');
            reader.close();

            scanner lexer = new scanner(new StringReader(source.toString()));
            parser syntax = new parser(lexer);
            syntax.parse();
            if (lexer.hasLexicalErrors()) {
                System.err.println("Programa nao executado devido a erros lexicos.");
                return;
            }
            syntax.executeProgram();
        } catch (Exception e) {
            System.err.println("Falha ao analisar o programa: " + e.getMessage());
        }
    }
}
