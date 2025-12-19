package hrl.terminal;

import hrl.terminal.console.Console;

interface Terminal {

    public var widthPixels: Int;
    public var heightPixels: Int;

    public var console: Console;

}