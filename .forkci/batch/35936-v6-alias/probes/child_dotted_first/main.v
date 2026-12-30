module main

import lib.zone.zone as child
import lib.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut p := same(zone.inner())
	p = child.Pair{3, 4}
	println('${p.b} ${sizeof(p)} ${zone.Own{}.n} ${child.limit} ${zone.limit}')
}
