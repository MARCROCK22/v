module main

import lib.app.zone

struct Mine[T] {
mut:
	data [zone.limit]T
}

fn main() {
	s := zone.slot(u8(9))
	m := Mine[u8]{}
	println('${s.data.len} ${s.data[4]} ${sizeof(zone.Slot[u8])} ${zone.count('x')} ${m.data.len} ${sizeof(Mine[u8])}')
}
