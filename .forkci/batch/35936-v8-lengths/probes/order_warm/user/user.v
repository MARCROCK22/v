module user

import x.zone

pub fn value() int {
	mut v := zone.value()
	v.n++
	return v.n
}
