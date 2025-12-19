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
    private var fontFile: String;

    public function new(width: Int, height: Int) {
        this.width = width;
        this.height = height;
    }

    public static function simple(width: Int, height: Int, title: String): TerminalBuilder {
        var simpleConsole = new SimpleConsole(width, height);
        var tb = new TerminalBuilder(width, height)
            .withTitle(title)
            .withConsole(simpleConsole)
            .withFont(createFont8x8())
            .withFontFile("terminal8x8.png");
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

    public function withFontFile(fontFile: String): TerminalBuilder {
        this.fontFile = fontFile;
        return this;
    }

    public function withConsole(console: Console): TerminalBuilder {
        this.console = console;
        return this;
    }

    public function build(): Terminal {
        switch(TERMINAL_BACKEND) {
            case "heaps":
                return new HeapsTerminal(this.width, this.height, this.console, cast (this.font, HeapsFont), this.fontFile);
            case _:
                throw new Exception("Unknown Terminal Backend Selected");
        }
    }

    private static function createFont8x8(): Font {
        switch(TERMINAL_BACKEND) {
            case "heaps":
                return new HeapsFont(8, 8);
            case _:
                throw new Exception("Unknown Terminal Backend Selected");
        }
    }

}