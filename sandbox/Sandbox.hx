import hrl.terminal.console.Console;
import hrl.terminal.TerminalBuilder;
import hrl.CP437.to_cp437;

var SCREEN_WIDTH: Int = 80; // In Tiles
var SCREEN_HEIGHT: Int = 50; // In Tiles

var TILE_WIDTH: Int = 8;
var TILE_HEIGHT: Int = 8;
var FONT_FILE: String = "terminal8x8.png";

class Sandbox extends hrl.App {

    var console: Console;

    var playerX: Int = 40;
    var playerY: Int = 25;

    var delta_counter: Float = 0;

    public function new() {
        var builder = TerminalBuilder.simple(SCREEN_WIDTH, SCREEN_HEIGHT, "HaxeRL Sandbox", TILE_WIDTH, TILE_HEIGHT, FONT_FILE);
        super(builder.build());

        this.console = this.terminal.console;
    }

    public function tick(delta: Float): Void {
        delta_counter += delta;
        if (delta_counter >= 0.1) { // Just run inputs 10 times per second
            this.playerInput();
            delta_counter = 0;
        }

        this.console.clear();
        this.console.set(playerX, playerY, to_cp437("@"), hrl.Color.YELLOW, hrl.Color.BLACK);
    }

    private function playerInput(): Void {
        if (this.isKeyDown(hrl.Key.LEFT) || this.isKeyDown(hrl.Key.A))
            playerX--;
        if (this.isKeyDown(hrl.Key.RIGHT) || this.isKeyDown(hrl.Key.D))
            playerX++;
        if (this.isKeyDown(hrl.Key.UP) || this.isKeyDown(hrl.Key.W))
            playerY--;
        if (this.isKeyDown(hrl.Key.DOWN) || this.isKeyDown(hrl.Key.S))
            playerY++;
    }

    public static function main() {
        new Sandbox();
    }
}