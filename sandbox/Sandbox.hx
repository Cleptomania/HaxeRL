import hrl.terminal.TerminalBuilder;
import hrl.CP437.to_cp437;

class Sandbox {
    public static function main() {
        var builder = TerminalBuilder.simple(80, 50, "HaxeRL Sandbox", 8, 8, "terminal8x8.png");
        var terminal = builder.build();
        var console = terminal.console;
        
        console.print(1, 1, "Hello World!");
        console.set(40, 25, to_cp437('@'), hrl.Color.RED, hrl.Color.WHITE);
    }
}