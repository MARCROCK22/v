module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	mut c := holder.get()
	c.rename('z')
	c.id++
	println('${c.label} ${c.id} ${c.text()} ${zone.count()}')
}
