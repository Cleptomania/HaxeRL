package hrl.terminal.backends.heaps;

import hrl.terminal.Font;

class HeapsFont extends Font {

    private final bitmap: h2d.Tile;
    private final tiles: Array<h2d.Tile>;

    public function new(bitmap: hxd.res.Image, tileWidth: Int, tileHeight: Int) {
        var imageInfo: hxd.res.Image.ImageInfo = bitmap.getInfo();
        super(imageInfo.width, imageInfo.height, tileWidth, tileHeight);

        this.bitmap = bitmap.toTile();

        // TODO: I think this works, haven't actually tested it and need to figure out mapping glyphs to tile IDs
        // Maybe a map of the character ID to h2d.Tile objects? I'd rather reference them by unicode char value than
        // by some arbitrary index ID.
        this.tiles = [
            for(y in 0 ... Std.int(this.height / tileHeight))
            for(x in 0 ... Std.int(this.width / tileWidth))
            this.bitmap.sub(x * tileWidth, y * tileHeight, tileWidth, tileHeight)
        ];
    }

}