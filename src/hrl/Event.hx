package hrl;

interface Event {}

class KeyDown implements Event {
    public var keyCode: Int;

    public function new(keyCode: Int) {
        this.keyCode = keyCode;
    }
}

class KeyUp implements Event {
    public var keyCode: Int;

    public function new(keyCode: Int) {
        this.keyCode = keyCode;
    }
}