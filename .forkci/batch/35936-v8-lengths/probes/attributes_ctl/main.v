module main

import lib.app.zone

fn main() {
	mut p := zone.make()
	p.b++
	println(zone.both(p, zone.Pair{1, 2, 4}))
}
