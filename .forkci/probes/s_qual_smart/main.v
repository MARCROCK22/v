module main

import m

type Any = m.Conf | m.Sub

struct P {
	v Any
	o ?m.Sub
mut:
	n m.Sub
}

fn main() {
	mut p := P{v: m.Conf{n: 3}, o: m.Sub{5}}
	if p.v is m.Conf {
		println((p.v).n)
		println((p.v).total())
	}
	if p.o != none {
		println((p.o).x)
	}
	(p.n) = m.Sub{6}
	println((p.n).x)
	q := &p
	println((q.n).x)
	println((*q).n.x)
}
