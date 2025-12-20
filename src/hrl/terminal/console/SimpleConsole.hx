package hrl.terminal.console;

import haxe.ds.Vector;

import hrl.CP437.to_cp437;
import hrl.Color;
import hrl.util.StringIterator;
import hrl.terminal.console.Console;

class SimpleConsole implements Console {

    public var width: Int;
	public var height: Int;

    public var tiles: Vector<Tile>;
    public var dirty: Bool;

    public function new(width, height) {
        this.width = width;
        this.height = height;

        var num_tiles: Int = width * height;
        this.tiles = new Vector(num_tiles);

        for (i in 0...num_tiles) {
            tiles[i] = new Tile(0, Color.WHITE, Color.BLACK);
        }
    }

    public function at(x: Int, y: Int): Int {
        return ((this.height - 1 - y) * this.width) + x;
    }

    public function clear(?color:RGBA): Void {
        if (color == null)
            color = Color.BLACK;
        
        for (tile in this.tiles) {
            tile.glyph = 32; // Space Character
            tile.foreground = Color.WHITE;
            tile.background = color;
        }
        
        this.dirty = true;
    }

    public function print(x: Int, y: Int, text: String, ?foreground: Null<RGBA>, ?background: Null<RGBA>): Void {
        if (foreground == null) foreground = Color.WHITE;
        if (background == null) background = Color.BLACK;
        var it = new StringIterator(text);
        for (char in it) {
            var cp = to_cp437(char);
            var index = this.tryAt(x, y);
            if (index != null) {
                this.tiles[index].glyph = cp;
                this.tiles[index].foreground = foreground;
                this.tiles[index].background = background;
            }
            x += 1;
        }

        this.dirty = true;
    }

    public function set(x: Int, y: Int, glyph: Int, foreground: RGBA, ?background: RGBA): Void {
        var index: Null<Int> = this.tryAt(x, y);
        if (index != null) {
            this.tiles[index].glyph = glyph;
            this.tiles[index].foreground = foreground;
            if (background == null) background = Color.BLACK;
            this.tiles[index].background = background;
        }

        this.dirty = true;
    }

    public function inBounds(x: Int, y: Int): Bool {
        return x >= 0 && x < this.width && y >= 0 && y < this.height;
    }

    public function tryAt(x: Int, y: Int): Null<Int> {
        if (this.inBounds(x, y)) {
            return this.at(x, y);
        } else {
            return null;
        }
    }

    
}