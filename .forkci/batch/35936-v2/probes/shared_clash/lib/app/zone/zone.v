module zone

import lib.zone

pub const limit = 77

pub fn total() int {
	return zone.number()
}

@[export: 'exported_total']
pub fn exported() int {
	return 1
}
