package hrl.terminal;

abstract class Font {
    
    public var width: Int;
    public var height: Int;

    public final tileWidth: Int;
    public final tileHeight: Int;

    public inline function new(tileWidth: Int, tileHeight: Int) {
        this.tileWidth = tileWidth;
        this.tileHeight = tileHeight;
    }

    public abstract function load(image: String): Void;

}