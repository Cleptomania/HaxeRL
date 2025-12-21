package hrl;

abstract class App {

    public var terminal: hrl.terminal.Terminal;
    public var console: hrl.terminal.console.Console;

    public function new(terminal: hrl.terminal.Terminal) {
        this.terminal = terminal;
        this.terminal.registerApp(this);
        this.console = terminal.console;
    }

    public function tick(delta: Float): Void {

    }

    public function isKeyDown(keyCode: Int): Bool {
        return this.terminal.isKeyDown(keyCode);
    }

    public function onEvent(event: hrl.Event): Void {

    }

    public function onKeyDown(event: hrl.Event.KeyDown): Void {

    }

    public function onKeyUp(event: hrl.Event.KeyUp): Void {

    }

}