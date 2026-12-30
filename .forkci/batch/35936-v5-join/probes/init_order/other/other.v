module other

import lib.app.zone

fn init() {
	println('other ${zone.limit}')
}

pub fn f() int {
	return zone.total()
}
