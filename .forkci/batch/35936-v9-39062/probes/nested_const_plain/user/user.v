module user

import draw.zone

const size = zone.limit

pub fn text() string {
	s := [size]u8{}.len.str()
	return s
}
