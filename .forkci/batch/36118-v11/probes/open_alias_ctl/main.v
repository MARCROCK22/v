module main

import lib

type Zan = int

fn main() {
	x := Zan(7)
	y := Zan(8)
	println(lib.name(x) == lib.Anything(x).type_name())
	println('${lib.text(x).contains('7')} ${'${lib.Anything(x)}'.contains('7')}')
	println('${lib.same(x, x)} ${lib.same(x, y)}')
}
