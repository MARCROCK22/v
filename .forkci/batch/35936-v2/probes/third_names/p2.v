module main

import user
import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	v := same(user.value())
	print('[${typeof(v).name} ${typeof(zone.Shared{}).name} ${v.n} ${same(zone.next())}] ')
}
