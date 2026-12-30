module main

import lib.app.zone

struct Wide {
	data [int(zone.Level.high)]u8
}

fn main() {
	println('${Wide{}.data.len} ${sizeof(Wide)}')
	println(zone.total())
}
