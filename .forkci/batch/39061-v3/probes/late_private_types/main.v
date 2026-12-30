module main

import maps.zone
import middle

fn main() {
	println(middle.run(zone.state()).n)
}
