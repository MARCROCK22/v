module main

import x.zone as other
import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut v := same(other.value())
	v.n++
	f := fn [v] () int {
		return v.n
	}
	print('[${f()} ${same(zone.next())}] ')
}
