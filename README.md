# HaxeRL

HaxeRL is a library for building traditional terminal based Roguelike games using Haxe.

It is built on-top of [Heaps](https://github.com/HeapsIO/heaps) which it uses for windowing, input, and rendering.

Currently this is extremely WIP and is being developed to support my attempt at making a [Roguelike Tutorial for Haxe](https://github.com/Cleptomania/haxe-roguelike)

## Installation

First off, you will need to install [HashLink](https://hashlink.haxe.org/), as that is currently the only supported target.

Currently HaxeRL depends on things which are not necessarily up to date on Haxelib, thus you should install the following dependencies like so from their respective git repositories:

```bash
haxelib git heaps https://github.com/HeapsIO/heaps.git master
haxelib git hlsdl https://github.com/HaxeFoundation/hashlink master libs/sdl
```

Finally you can install HaxeRL with:

```bash
haxelib git haxerl https://github.com/Cleptomania/haxerl.git master
```

## Hello World

Below is a basic Hello World example that will print out "Hello World!" to the console. For a full sample application of this with an accompanying `hxml` buildscript and folder structure, see [Part 1](https://github.com/Cleptomania/haxe-roguelike/tree/master/code/Part%201) of the [Haxe Roguelike Tutorial](https://github.com/Cleptomania/haxe-roguelike) which utilizes HaxeRL.

```haxe
import hrl.terminal.TerminalBuilder;
import hrl.terminal.console.Console;

class Main extends hrl.App {

    public function new() {
        var builder = TerminalBuilder.simple(80, 50, "Roguelike Tutorial", 8, 8, "terminal8x8.png");
        super(builder.build());
    }

    override function tick(delta: Float): Void {
        this.console.clear();
        this.console.print(1, 1, "Hello World!");
    }

    static function main(): Void {
        new Main();
    }
}
```