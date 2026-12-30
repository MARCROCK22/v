module main

import user
import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut v := same(user.value())
	v.n++
	f := fn [v] () int {
		return v.n
	}
	print('[${same(user.report())} ${f()} ${same(zone.next())}] ')
}
