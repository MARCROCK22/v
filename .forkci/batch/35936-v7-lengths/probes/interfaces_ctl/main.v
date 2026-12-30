module main

import lib.app.zone

fn main() {
	t := zone.Tool{
		own: zone.Pair{1, 2, 3}
	}
	println('${zone.show(t)}, ${zone.far(t)}')
	println('${zone.which(zone.low_pair())}, ${zone.which(zone.Pair{})}, ${zone.which(zone.low_level())}, ${zone.which(zone.Level.low)}')
}
