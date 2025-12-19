package hrl.terminal.backends.heaps;

import hrl.terminal.Font;

class HeapsFont extends Font {

    private var bitmap: h2d.Tile;
    private var tiles: Array<h2d.Tile>;

    public function new(tileWidth: Int, tileHeight: Int) {
        super(tileWidth, tileHeight);
    }

    public function load(image: String) {
        var imageHeaps: hxd.res.Image = hxd.Res.loader.load(image).toImage();
        var imageInfo: hxd.res.Image.ImageInfo = imageHeaps.getInfo();
        this.width = imageInfo.width;
        this.height = imageInfo.height;

        this.bitmap = imageHeaps.toTile();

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