module zone

import lib.zone


pub fn report() string {
	mut arr := [zone.limit]int{}
	arr[4] = 9
	return arr.len.str()
}
