module main

import lib

struct Ban[T] {
	n T
}

fn main() {
	x := Ban[int]{ n: 7 }
	y := Ban[int]{ n: 8 }
	println('${lib.name(x) != ''} ${lib.name(x) == lib.Anything(x).type_name()}')
	println('${lib.text(x).contains('n: 7')} ${lib.text(x) == '${lib.Anything(x)}'}')
	println('${lib.same(x, x)} ${lib.same(x, y)} ${lib.same(x, lib.Ban{})}')
}
