module deep

import holder
import draw.shapes as zone

struct Use {
	value zone.Shared
}


fn same[T](value T) T {
	return value
}

pub fn run() {
	println(zone.count())
	println(Use{holder.get()}.value.id)
}
