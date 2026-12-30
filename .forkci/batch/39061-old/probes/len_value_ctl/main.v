module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut a := [zone.limit]int{init: index}
	a[6]++
	b := [zone.narrow]int{}
	c := [zone.limit * 2 + 1]int{}
	mut sum := 0
	for x in a {
		sum += x
	}
	println('${a.len} ${b.len} ${c.len} ${sum} ${same(zone.sizes())}')
}
