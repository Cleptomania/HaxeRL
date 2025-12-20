package hrl.terminal;

import hrl.terminal.backends.heaps.HeapsTerminal;
import haxe.Exception;
import hrl.terminal.backends.heaps.HeapsFont;
import hrl.terminal.console.SimpleConsole;
import hrl.terminal.console.Console;

enum TerminalBackend {
    HEAPS;
}

class TerminalBuilder {

    public var backend: TerminalBackend = HEAPS;

    private var width: Int;
    private var height: Int;

    private var title: String = "";

    private var console: Console;

    private var font: Font;
    private var fontFile: String;

    public function new(width: Int, height: Int) {
        this.width = width;
        this.height = height;
    }

    public static function simple(width: Int, height: Int, title: String, tileWidth: Int, tileHeight: Int, fontFile: String): TerminalBuilder {
        var simpleConsole = new SimpleConsole(width, height);
        var tb = new TerminalBuilder(width, height)
            .withTitle(title)
            .withConsole(simpleConsole)
            .withFontFile(fontFile)
            .withBackend(HEAPS);
        tb.withFont(TerminalBuilder.createFont(tb.backend, tileWidth, tileHeight));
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

    public function withBackend(backend: TerminalBackend): TerminalBuilder {
        this.backend = backend;
        return this;
    }

    public function build(): Terminal {
        switch(this.backend) {
            case HEAPS:
                return new HeapsTerminal(
                    this.width * this.font.tileWidth,
                    this.height * this.font.tileHeight,
                    this.title,
                    this.console,
                    cast (this.font, HeapsFont),
                    this.fontFile
                );
            case _:
                throw new Exception("Unknown Terminal Backend Selected");
        }
    }

    private static function createFont(backend: TerminalBackend, tileWidth: Int, tileHeight: Int): Font {
        switch(backend) {
            case HEAPS:
                return new HeapsFont(tileWidth, tileHeight);
            case _:
                throw new Exception("Unknown Terminal Backend Selected");
        }
    }

}