# HaxeRL

HaxeRL is a library for building traditional terminal based Roguelike games using Haxe.

It is built on-top of [Heaps](https://github.com/HeapsIO/heaps) which it uses for windowing, input, and rendering.

Currently this is extremely WIP and is being developed to support my attempt at making a [Roguelike Tutorial for Haxe](https://github.com/Cleptomania/haxe-roguelike)

## Hello World

```haxe
import hrl.terminal.TerminalBuilder;
import hrl.terminal.console.Console;

class Main extends hrl.App {

    public function new() {
        var builder = TerminalBuilder.simple(80, 50, "Roguelike Tutorial", 8, 8, "terminal8x8.png");
        super(builder.build());
    }

    public function tick(delta: Float): Void {
        this.console.clear();
        this.console.print(1, 1, "Hello World!");
    }

    static function main(): Void {
        new Main();
    }
}
```