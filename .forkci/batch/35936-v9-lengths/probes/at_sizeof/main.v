module main

import lib.app.zone

fn main() {
	println(sizeof([zone.limit]u8))
	println(zone.total())
}
