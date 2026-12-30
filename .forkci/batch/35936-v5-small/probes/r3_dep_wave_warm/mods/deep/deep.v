module deep

import user
import lib.app.zone

fn same[T](value T) T {
	return value
}

pub fn next() string {
	mut v := same(user.value())
	v.n++
	f := fn [v] () int {
		return v.n
	}
	return '${f()} ${same(zone.next())}'
}
