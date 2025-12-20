package hrl;

abstract class App {

    public var terminal: hrl.terminal.Terminal;
    public var console: hrl.terminal.console.Console;

    public function new(terminal: hrl.terminal.Terminal) {
        this.terminal = terminal;
        this.terminal.registerApp(this);
        this.console = terminal.console;
    }

    abstract public function tick(delta: Float): Void;

    public function isKeyDown(keyCode: Int): Bool {
        return this.terminal.isKeyDown(keyCode);
    }
}