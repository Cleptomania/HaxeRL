package hrl.terminal.backends.heaps;

import hrl.terminal.Terminal;
import hrl.terminal.console.Console;

class HeapsTerminal extends hxd.App implements Terminal {

    public var app: hrl.App;

    public var widthPixels: Int;
    public var heightPixels: Int;
    public var title: String;

    public var console: Console;

    public var font: HeapsFont;
    private var fontFile: String;

    private var group: h2d.TileGroup;
    private var backgroundColorGroup: h2d.TileGroup;
    private var colorTileCache: Map<Int, h2d.Tile> = new Map();

    public function new(widthPixels: Int, heightPixels: Int, title: String, console: Console, font: HeapsFont, fontFile: String) {
        super();
        this.widthPixels = widthPixels;
        this.heightPixels = heightPixels;
        this.title = title;
        this.console = console;
        this.font = font;
        this.fontFile = fontFile;
    }

    override function init() {
        hxd.Window.getInstance().resize(this.widthPixels, this.heightPixels);
        hxd.Window.getInstance().title = this.title;

        hxd.Window.getInstance().addEventTarget(onEvent);

        hxd.Res.initLocal();
        this.font.load(fontFile);
        
        this.backgroundColorGroup = new h2d.TileGroup(this.font.backgroundTile);
        s2d.add(this.backgroundColorGroup, 0);
        this.group = new h2d.TileGroup(this.font.bitmap);
        s2d.add(this.group, 1);
    }

    function onEvent(event: hxd.Event): Void {
        switch(event.kind) {
            case EKeyDown:
                var keyDown = new hrl.Event.KeyDown(event.keyCode);
                this.app.onEvent(keyDown);
                this.app.onKeyDown(keyDown);
            case EKeyUp:
                var keyUp = new hrl.Event.KeyUp(event.keyCode);
                this.app.onEvent(keyUp);
                this.app.onKeyUp(keyUp);
            case _:

        }
    }

    override function update(delta: Float) {
        if (app != null) {
            app.tick(delta);
        }

        if (this.console.dirty) {
            this.group.clear();

            for (y in 0...this.console.height) {
                for (x in 0...this.console.width) {
                    var index = this.console.at(x, y);
                    var tile = this.console.tiles[index];
                    var glyphTile = this.font.tiles[tile.glyph];

                    this.backgroundColorGroup.addColor(
                        x * this.font.tileWidth,
                        y * this.font.tileHeight,
                        tile.background.r,
                        tile.background.g,
                        tile.background.b,
                        tile.background.a,
                        this.font.backgroundTile
                    );

                    this.group.addColor(
                        x * this.font.tileWidth,
                        y * this.font.tileHeight,
                        tile.foreground.r,
                        tile.foreground.g,
                        tile.foreground.b,
                        tile.foreground.a,
                        glyphTile
                    );
                }
            }

            this.console.dirty = false;
        }
    }

    public function registerApp(app: hrl.App): Void {
        this.app = app;
    }

    public function isKeyDown(keyCode: Int): Bool {
        return hxd.Key.isDown(keyCode);
    }
}
