module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut m := map[string][zone.limit]int{}
	mut one := [zone.limit]int{}
	one[6] = 4
	m['a'] = one
	mut list := [][zone.limit]int{}
	list << one
	copy := same(one)
	println('${m['a'][6]} ${list[0].len} ${list[0][6]} ${copy.len}')
}
