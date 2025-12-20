package hrl;

abstract class App {

    public var terminal: hrl.terminal.Terminal;

    public function new(terminal: hrl.terminal.Terminal) {
        this.terminal = terminal;
        this.terminal.registerApp(this);
    }

    abstract public function tick(delta: Float): Void;

    public function isKeyDown(keyCode: Int): Bool {
        return this.terminal.isKeyDown(keyCode);
    }
}