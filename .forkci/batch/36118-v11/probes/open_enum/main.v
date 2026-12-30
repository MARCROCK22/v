module main

import lib

enum Ban {
	is7
	is8
}

fn main() {
	x := Ban.is7
	y := Ban.is8
	println(lib.name(x) == lib.Anything(x).type_name())
	println('${lib.text(x).contains('is7')} ${'${lib.Anything(x)}'.contains('is7')}')
	println('${lib.same(x, x)} ${lib.same(x, y)}')
}
