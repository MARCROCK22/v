module main

import lib

struct Zan {
	n int
}

fn main() {
	x := Zan{ n: 7 }
	y := Zan{ n: 8 }
	println('${lib.name(x) != ''} ${lib.name(x) == lib.Anything(x).type_name()}')
	println('${lib.text(x).contains('n: 7')} ${lib.text(x) == '${lib.Anything(x)}'}')
	println('${lib.same(x, x)} ${lib.same(x, y)} ${lib.same(x, lib.Ban{})}')
	println(lib.same(lib.Ban{ reason: 'a' }, lib.Ban{ reason: 'b' }))
}
