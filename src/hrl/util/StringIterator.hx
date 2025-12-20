package hrl.util;

class StringIterator {

    var str: String;
    var i: Int;

    public inline function new(str: String) {
        this.str = str;
        this.i = 0;
    }

    public function hasNext(): Bool {
        return i < str.length;
    }

    public function next(): String {
        return str.charAt(i++);
    }
}