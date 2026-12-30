module user

import lib.app.zone

pub fn size() int {
	arr := [zone.limit]int{}
	return arr.len
}
