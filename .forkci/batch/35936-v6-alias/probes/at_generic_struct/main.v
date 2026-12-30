module main

import lib.app.zone

struct Mine[T] {
mut:
	data [zone.limit]T
}

fn main() {
	mut m := Mine[u8]{}
	m.data[6] = 3
	println('${m.data.len} ${m.data[6]} ${sizeof(Mine[u8])}')
	println(zone.total())
}
