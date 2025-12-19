package hrl.terminal.backends.heaps;

import hrl.terminal.Terminal;
import hrl.terminal.console.Console;

class HeapsTerminal extends Terminal {

    private var heapsApp: hxd.App;

    public function new(widthPixels: Int, heightPixels: Int, console: Console, font: HeapsFont) {
        super(widthPixels, heightPixels, console, font);
        this.heapsApp = new HeapsTerminalApp();
    }

}

class HeapsTerminalApp extends hxd.App {

    override function init() {

    }
}