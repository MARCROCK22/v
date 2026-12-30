module main

import lib.app.zone

fn main() {
	row := [zone.limit]u8{init: 2}
	println('${row.len} ${row[6]}')
	println(zone.total())
}
