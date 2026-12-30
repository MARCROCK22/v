module user

import draw.zone


pub fn text() string {
	s := match 6 {
		0...zone.limit { "in" }
		else { "out" }
	}
	return s
}
