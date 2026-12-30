module main

import lib

struct Zod {
	n int
}

type Zan = Zod

fn main() {
	x := Zan(Zod{ n: 7 })
	y := Zan(Zod{ n: 8 })
	println('${lib.name(x) != ''} ${lib.name(x) == lib.Anything(x).type_name()}')
	println('${lib.text(x).contains('n: 7')} ${lib.text(x) == '${lib.Anything(x)}'}')
	println('${lib.same(x, x)} ${lib.same(x, y)} ${lib.same(x, lib.Ban{})}')
}
