module user

import draw.room


pub fn text() string {
	s := match 6 {
		0...room.limit { "in" }
		else { "out" }
	}
	return s
}
