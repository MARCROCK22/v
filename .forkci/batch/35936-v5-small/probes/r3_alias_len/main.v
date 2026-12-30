module main

import lib.app.zone

fn main() {
	o := zone.Own{}
	println('${zone.sizes()} ${o.near.len} ${o.far.len}')
}
