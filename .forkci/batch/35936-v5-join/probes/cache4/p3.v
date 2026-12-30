module main

import lib.app.zone
import user

fn same[T](value T) T {
	return value
}

fn main() {
	mut v := user.value()
	v.id++
	print('[${same(user.report())} ${v.id} ${same(zone.next())}] ')
}
