module main

import maps.zone
import tools

fn main() {
	println('${tools.same(zone.Shared{}).n} ${tools.Box[zone.Shared]{}.value.n}')
}
