package hrl.terminal;

import hrl.terminal.console.SimpleConsole;
import hrl.terminal.console.Console;

class TerminalBuilder {

    private var width: Int;
    private var height: Int;

    private var title: String;

    private var console: Console;

    public function new(width: Int, height: Int, title: String, console: Console) {
        this.width = width;
        this.height = height;
        this.title = title;
        this.console = console;
    }

    public static function simple(width: Int, height: Int, title: String): TerminalBuilder {
        var simpleConsole = new SimpleConsole(width, height);
        var tb = new TerminalBuilder(width, height, title, simpleConsole);
        return tb;
    }

    public function withTitle(title: String): TerminalBuilder {
        this.title = title;
        return this;
    }


}