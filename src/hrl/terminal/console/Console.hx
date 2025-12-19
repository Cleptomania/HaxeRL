package hrl.terminal.console;

import hrl.Color;

@:structInit class Tile {
    public var glyph: Int;
    public var foreground: RGBA;
    public var background: RGBA;

    public inline function new(glyph: Int, foreground: RGBA, background: RGBA) {
        this.glyph = glyph;
        this.foreground = foreground;
        this.background = background;
    }
}

interface Console {

    public var width: Int;
    public var height: Int;

    public function at(x: Int, y: Int): Int;

    public function clear(?color: RGBA): Void;

    public function set(x: Int, y: Int, glyph: Int, foreground: RGBA, background: RGBA): Void;

}
