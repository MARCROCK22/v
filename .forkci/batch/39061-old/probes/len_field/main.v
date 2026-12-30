module main

import lib.app.zone

struct Box {
mut:
	a [zone.limit]u8
	b [zone.limit + 1]u8
	c [zone.twice]u8
	d [2][zone.limit]u8
}

fn main() {
	mut b := Box{}
	b.a[6] = 1
	b.d[1][6] = 2
	o := zone.Own{}
	println('${b.a.len} ${b.b.len} ${b.c.len} ${b.d.len} ${b.d[0].len} ${sizeof(Box)}')
	println('${o.near.len} ${o.far.len} ${o.deep.len} ${o.deep[0].len} ${sizeof(zone.Own)}')
}
