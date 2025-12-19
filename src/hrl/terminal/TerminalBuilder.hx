package hrl.terminal;

import hrl.terminal.backends.heaps.HeapsTerminal;
import haxe.Exception;
import hrl.terminal.backends.heaps.HeapsFont;
import hrl.terminal.console.SimpleConsole;
import hrl.terminal.console.Console;

class TerminalBuilder {

    public static var TERMINAL_BACKEND: String = "heaps";

    private var width: Int;
    private var height: Int;

    private var title: String;

    private var console: Console;
    private var font: Font;

    public function new(width: Int, height: Int, title: String, console: Console, font: Font) {
        this.width = width;
        this.height = height;
        this.title = title;
        this.console = console;
        this.font = font;
    }

    public static function simple(width: Int, height: Int, title: String): TerminalBuilder {
        var simpleConsole = new SimpleConsole(width, height);
        var tb = new TerminalBuilder(width, height, title, simpleConsole, createDefaultFont8x8());
        return tb;
    }

    public function withTitle(title: String): TerminalBuilder {
        this.title = title;
        return this;
    }

    public function withFont(font: Font): TerminalBuilder {
        this.font = font;
        return this;
    }

    public function build(): Terminal {
        switch(TERMINAL_BACKEND) {
            case "heaps":
                return new HeapsTerminal(this.width, this.height, this.font);
            case _:
                throw new Exception("Unknown Terminal Backend Selected");
        }
    }

    private static function createDefaultFont8x8(): Font {
        switch(TERMINAL_BACKEND) {
            case "heaps":
                return new HeapsFont(hxd.Res.terminal8x8, 8, 8);
            case _:
                throw new Exception("Unknown Terminal Backend Selected");
        }
    }

}