package hrl.terminal.backends.heaps;

import hrl.terminal.Terminal;
import hrl.terminal.console.Console;

class HeapsTerminal extends hxd.App implements Terminal {

    public var widthPixels: Int;
    public var heightPixels: Int;

    public var console: Console;

    public var font: Font;
    private var fontFile: String;

    public function new(widthPixels: Int, heightPixels: Int, console: Console, font: HeapsFont, fontFile: String) {
        super();
        this.widthPixels = widthPixels;
        this.heightPixels = heightPixels;
        this.console = console;
        this.font = font;
    }

    override function init() {
        this.font.load(fontFile);
    }

}
