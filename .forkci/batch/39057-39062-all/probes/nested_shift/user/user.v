module user

import draw.zone

const bits = 1 << zone.limit

pub fn text() string {
	s := "${bits} ${1 << zone.limit}"
	return s
}
