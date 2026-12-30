module main

import lib.app.sub.zone
import lib.app.zone as mid
import lib.zone as low

fn same[T](value T) T {
	return value
}

fn main() {
	println(same('${zone.next()} ${mid.next()} ${low.number()}'))
}
