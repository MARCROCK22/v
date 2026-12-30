module main

import lib.app.zone

struct Wide {
	data [2][zone.limit]u8
}

fn main() {
	w := Wide{}
	println('${w.data.len} ${w.data[1].len} ${sizeof(Wide)}')
	println(zone.total())
}
