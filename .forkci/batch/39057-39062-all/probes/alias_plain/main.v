module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut c := holder.get()
	c.rename('z')
	c.id++
	println('${c.label} ${c.id} ${c.text()} ${zone.count()}')
}
