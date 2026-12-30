module zone

import lib.zone

pub const limit = 77

pub fn total() int {
	return zone.number()
}

fn init() {
	println('app ${zone.limit}')
}
