package hrl;

typedef RGB = {
    r: Float,
    g: Float,
    b: Float,
}

typedef RGBA = {
    > RGB,
    a: Float
}

class Color {

    // TODO: I'd rather these be defined as integers, and somehow auto-normalized into floats.
    public static var WHITE: RGBA = {r: 1.0, g: 1.0, b: 1.0, a: 1.0};
    public static var BLACK: RGBA = {r: 0.0, g: 0.0, b: 0.0, a: 1.0};
    public static var RED: RGBA   = {r: 1.0, g: 0.0, b: 0.0, a: 1.0};
    public static var GREEN: RGBA = {r: 0.0, g: 1.0, b: 0.0, a: 1.0};
    public static var BLUE: RGBA  = {r: 0.0, g: 0.0, b: 1.0, a: 1.0};
    public static var YELLOW: RGBA = {r: 1.0, g: 1.0, b: 0.0, a: 1.0};
    
}

