module main

import maps.zone
import middle

fn main() {
	println(zone.Shared{}.id)
	middle.run()
}
