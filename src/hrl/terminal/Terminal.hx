package hrl.terminal;

import hrl.terminal.console.Console;

abstract class Terminal {

    public var widthPixels: Int;
    public var heightPixels: Int;

    public var console: Console;

    public var font: Font;

    public function new(widthPixels: Int, heightPixels: Int, console: Console, font: Font) {
        this.widthPixels = widthPixels;
        this.heightPixels = heightPixels;
        this.console = console;
        this.font = font;
    }

}