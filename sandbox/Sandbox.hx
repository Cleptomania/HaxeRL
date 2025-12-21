import hrl.terminal.console.Console;
import hrl.terminal.TerminalBuilder;
import hrl.CP437.to_cp437;

var SCREEN_WIDTH: Int = 80; // In Tiles
var SCREEN_HEIGHT: Int = 50; // In Tiles

var TILE_WIDTH: Int = 8;
var TILE_HEIGHT: Int = 8;
var FONT_FILE: String = "terminal8x8.png";

class Sandbox extends hrl.App {

    var playerX: Int = 40;
    var playerY: Int = 25;

    public function new() {
        var builder = TerminalBuilder.simple(SCREEN_WIDTH, SCREEN_HEIGHT, "HaxeRL Sandbox", TILE_WIDTH, TILE_HEIGHT, FONT_FILE);
        super(builder.build());
    }

    override function tick(delta: Float): Void {
        this.console.clear();
        this.console.set(playerX, playerY, to_cp437("@"), hrl.Color.YELLOW, hrl.Color.BLACK);
    }

    override function onKeyDown(event: hrl.Event.KeyDown): Void {
        switch (event.keyCode) {
            case hrl.Key.LEFT | hrl.Key.A:
                playerX--;
            case hrl.Key.RIGHT | hrl.Key.D:
                playerX++;
            case hrl.Key.UP | hrl.Key.W:
                playerY--;
            case hrl.Key.DOWN | hrl.Key.S:
                playerY++;
        }
    }

    public static function main() {
        new Sandbox();
    }
}