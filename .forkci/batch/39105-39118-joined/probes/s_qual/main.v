module main

import m

struct P {
	conf m.Conf
}

fn main() {
	p := P{conf: m.Conf{n: 3, sub: m.Sub{x: 4}}}
	println((p.conf).n)
	println(((p.conf).sub).x)
	println((p.conf).total())
	println((m.conf).total())
	println((m.conf.sub).x)
	f := (p.conf).total
	println(f())
	println((m.items).len)
	println((m.items).map(it + 1))
}
