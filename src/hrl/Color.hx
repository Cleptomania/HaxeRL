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

// TODO: I'd rather these be defined as integers, and somehow auto-normalized into floats.
var WHITE: RGBA = {r: 1.0, g: 1.0, b: 1.0, a: 1.0};
var BLACK: RGBA = {r: 0.0, g: 0.0, b: 0.0, a: 1.0};
var RED: RGBA   = {r: 1.0, g: 0.0, b: 0.0, a: 1.0};
var GREEN: RGBA = {r: 0.0, g: 1.0, b: 0.0, a: 1.0};
var BLUE: RGBA  = {r: 0.0, g: 0.0, b: 1.0, a: 1.0};
var YELLOW: RGBA = {r: 1.0, g: 1.0, b: 0.0, a: 1.0};