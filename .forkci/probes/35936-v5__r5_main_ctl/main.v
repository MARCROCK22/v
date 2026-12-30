module main

import lib.app.zone

fn main() {
	o := zone.Opt{}
	println('${o.n} ${o.f} ${int(o.e)} ${zone.made()}')
}
