module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	println(holder.get().id + zone.count())
	println([]zone.Shared{}.len)
}
