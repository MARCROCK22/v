module main

import holder
import maps.zone as z
import draw.shapes as s

fn same[T](value T) T {
	return value
}

fn main() {
	mut c := same(holder.get())
	c.id++
	read := fn [c] () int {
		return c.id
	}
	println('${c.label} ${c.id} ${read()} ${z.limit + s.count()}')
}
