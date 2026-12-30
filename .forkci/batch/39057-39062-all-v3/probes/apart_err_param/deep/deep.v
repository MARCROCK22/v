module deep

import holder
import draw.shapes as zone

fn use(value zone.Shared) {
	println(value.id)
}


fn same[T](value T) T {
	return value
}

pub fn run() {
	println(zone.count())
	use(holder.get())
}
