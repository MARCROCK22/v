module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	mut c := same(holder.get())
	c.id++
	read := fn [c] () int {
		return c.id
	}
	println('${c.label} ${c.id} ${read()} ${zone.count()}')
}
