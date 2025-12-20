package hrl.terminal;

import hrl.terminal.console.Console;

interface Terminal {

    public var app: hrl.App;

    public var widthPixels: Int;
    public var heightPixels: Int;

    public var console: Console;

    public function isKeyDown(keyCode: Int): Bool;

    public function registerApp(app: hrl.App): Void;

}