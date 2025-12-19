package hrl.terminal;

abstract class Font {
    
    public final width: Int;
    public final height: Int;

    public final tileWidth: Int;
    public final tileHeight: Int;

    public inline function new(width: Int, height: Int, tileWidth: Int, tileHeight: Int) {
        this.width = width;
        this.height = height;
        this.tileWidth = tileWidth;
        this.tileHeight = tileHeight;
    }

}