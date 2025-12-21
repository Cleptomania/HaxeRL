package hrl;

class Random {

    public static inline function bool(): Bool {
        return Math.random() < 0.5;
    }

    public static inline function int(min: Int, max: Int): Int {
        return Math.floor(Math.random() * (max - min)) + min;
    }

    public static inline function float(min: Float, max: Float): Float {
        return Math.random() * (max - min) + min;
    }
}