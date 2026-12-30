module main

import lib.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut p := same(zone.inner())
	p.b++
	o := zone.Own{}
	q := same(zone.Pair{})
	println('${p.b} ${sizeof(p)} ${sizeof(q)} ${o.n} ${o.far.len} ${zone.limit}')
}
