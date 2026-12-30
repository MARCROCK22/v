module main

import lib.app.zone

fn main() {
	o := zone.LowOpt{}
	println('${zone.own_twice} ${zone.low_twice} ${o.n} ${o.o.n} ${zone.Opt{}.n} ${zone.low_limit(1)} ${zone.own_limit('a')} ${zone.limit}')
}
