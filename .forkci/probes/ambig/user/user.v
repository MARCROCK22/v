module user

import b.zone

pub fn report() string {
	mut arr := [zone.limit]int{}
	arr[4] = 9
	return arr.len.str()
}
