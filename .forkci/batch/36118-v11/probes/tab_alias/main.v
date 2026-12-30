module main

import lib

type Ban = int

fn main() {
	x := Ban(7)
	y := Ban(8)
	println('${lib.name(x) != ''} ${lib.name(x) == lib.Anything(x).type_name()}')
	println('${lib.text(x).contains('7')} ${lib.text(x) == '${lib.Anything(x)}'}')
	println('${lib.same(x, x)} ${lib.same(x, y)} ${lib.same(x, lib.Ban{})}')
}
