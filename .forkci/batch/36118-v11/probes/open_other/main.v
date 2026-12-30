module main

import lib
import other

struct Ban {
	n int
}

fn main() {
	x := Ban{ n: 7 }
	y := Ban{ n: 8 }
	println(lib.name(x) == lib.Anything(x).type_name())
	println('${lib.text(x).contains('n: 7')} ${'${lib.Anything(x)}'.contains('n: 7')}')
	println('${lib.same(x, x)} ${lib.same(x, y)}')
	println(other.Ban[int]{ item: 9 }.item)
}
