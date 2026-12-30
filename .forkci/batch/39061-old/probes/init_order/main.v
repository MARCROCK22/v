module main

import other
import lib.app.zone

fn main() {
	println('main ${zone.total()} ${other.f()}')
}
