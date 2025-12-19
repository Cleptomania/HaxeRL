package hrl;

typedef RGB = {
    r: Int,
    g: Int,
    b: Int,
}

typedef RGBA = {
    > RGB,
    a: Int
}

var WHITE: RGBA = {r: 255, g: 255, b: 255, a: 255};
var BLACK: RGBA = {r: 255, g: 255, b: 255, a: 255};