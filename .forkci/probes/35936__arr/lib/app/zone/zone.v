module zone

import lib.zone

pub const limit = 77

pub fn report() string {
	mut arr := [zone.limit]int{}
	arr[4] = 9
	return arr.len.str()
}
