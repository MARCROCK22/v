module main

import lib.app.zone

fn main() {
	println(zone.names())
	println(zone.Shared{}.where())
	println(zone.Shared{})
	println(typeof(zone.Shared{}).name)
	println(typeof[zone.Shared]().name)
	println(typeof([zone.Shared{}]).name)
}
