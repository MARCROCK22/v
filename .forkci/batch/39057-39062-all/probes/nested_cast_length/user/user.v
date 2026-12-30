module user

import draw.zone


pub fn text() string {
	s := [int(zone.wide)]u8{}.len.str()
	return s
}
