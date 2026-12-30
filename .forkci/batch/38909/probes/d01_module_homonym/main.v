module main

import lib

struct Item {
	name string
}

fn main() {
	a := lib.twice(Item{'m'})
	println(a[1].name)
	b := lib.twice(lib.own())
	println(b[1].id)
	c := lib.named(Item{'n'})
	println(c['a'].name)
	d := lib.passed(Item{'p'})
	println(d[0].name)
	e := lib.passed(lib.own())
	println(e[0].id)
	println(lib.same(Item{'q'}).name)
	i, xs := lib.mixed(Item{'r'})
	println(i.id)
	println(xs[0].name)
}
