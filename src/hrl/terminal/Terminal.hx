package hrl.terminal;

abstract class Terminal {

    public var widthPixels: Int;
    public var heightPixels: Int;

    public function new(widthPixels: Int, heightPixels: Int) {
        this.widthPixels = widthPixels;
        this.heightPixels = heightPixels;
    }

}