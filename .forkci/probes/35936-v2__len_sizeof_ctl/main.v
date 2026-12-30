module main

import lib.app.zone

struct Box {
	a [zone.wide]u8
	b [sizeof(zone.Pair)]u8
}

fn main() {
	a := [zone.wide]int{}
	println('${a.len} ${sizeof(Box)}')
}
