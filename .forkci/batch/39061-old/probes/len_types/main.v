module main

import lib.app.zone

type Row = [zone.limit]u16
type Mine = [zone.limit]int | string

struct Give {}

fn (g Give) fill(x [5]int) int {
	return x.len * 10
}

fn main() {
	e := zone.either()
	s := match e {
		string { 0 }
		else { 1 }
	}
	m := Mine([zone.limit]int{})
	n := if m is string { 0 } else { 2 }
	println('${sizeof(Row)} ${sizeof(zone.Far)} ${sizeof(zone.Own)} ${s} ${n}')
	println('${zone.use(zone.Fill{})} ${zone.use(Give{})}')
}
