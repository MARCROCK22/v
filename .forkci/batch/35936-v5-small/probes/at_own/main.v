module main

import lib.app.zone

fn main() {
	o := zone.Own{}
	println('${o.data.len} ${sizeof(zone.Own)}')
	println(zone.total())
}
