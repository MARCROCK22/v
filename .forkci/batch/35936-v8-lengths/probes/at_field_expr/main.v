module main

import lib.app.zone

struct Wide {
	data [zone.limit * 2 + 1]u8
}

fn main() {
	println('${Wide{}.data.len} ${sizeof(Wide)}')
	println(zone.total())
}
