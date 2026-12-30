module user

import draw.room


pub fn text() string {
	s := [int(room.wide)]u8{}.len.str()
	return s
}
