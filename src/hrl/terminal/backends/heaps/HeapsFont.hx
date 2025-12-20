package hrl.terminal.backends.heaps;

import hrl.terminal.Font;

class HeapsFont extends Font {

    public var bitmap: h2d.Tile;
    public var tiles: Array<h2d.Tile>;
    public var backgroundTile: h2d.Tile;

    public function new(tileWidth: Int, tileHeight: Int) {
        super(tileWidth, tileHeight);
    }

    public function load(image: String) {
        var imageHeaps: hxd.res.Image = hxd.Res.loader.load(image).toImage();
        var imageInfo: hxd.res.Image.ImageInfo = imageHeaps.getInfo();
        this.width = imageInfo.width;
        this.height = imageInfo.height;

        this.bitmap = imageHeaps.toTile();

        this.backgroundTile = h2d.Tile.fromColor(0xFFFFFF, tileWidth, tileHeight);
    
        this.tiles = [
            for(y in 0 ... Std.int(this.height / tileHeight))
            for(x in 0 ... Std.int(this.width / tileWidth))
            this.bitmap.sub(x * tileWidth, y * tileHeight, tileWidth, tileHeight)
        ];
    }

}