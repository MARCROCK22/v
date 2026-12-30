module main

import a.b.c.zone

fn same[T](value T) T {
	return value
}

struct Mine {
	data [zone.limit]u8
}

fn main() {
	o := same(zone.Own{})
	println('${same(zone.sizes())} ${zone.low_sizes()} ${o.near.len} ${o.far.len} ${sizeof(Mine)}')
}
