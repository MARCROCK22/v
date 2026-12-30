module main

import lib

struct Inner {
	n int
}

type Zan = Inner

fn main() {
	x := Zan(Inner{ n: 7 })
	y := Zan(Inner{ n: 8 })
	println('${lib.name(x) != ''} ${lib.name(x) == lib.Anything(x).type_name()}')
	println('${lib.text(x).contains('n: 7')} ${lib.text(x) == '${lib.Anything(x)}'}')
	println('${lib.same(x, x)} ${lib.same(x, y)} ${lib.same(x, lib.Ban{})}')
}
