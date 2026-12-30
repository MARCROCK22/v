module main

import lib

struct Zed {
	n int
}

type Ban = Zed

fn main() {
	x := Ban(Zed{ n: 7 })
	y := Ban(Zed{ n: 8 })
	println('${lib.name(x) != ''} ${lib.name(x) == lib.Anything(x).type_name()}')
	println('${lib.text(x).contains('n: 7')} ${lib.text(x) == '${lib.Anything(x)}'}')
	println('${lib.same(x, x)} ${lib.same(x, y)} ${lib.same(x, lib.Ban{})}')
}
