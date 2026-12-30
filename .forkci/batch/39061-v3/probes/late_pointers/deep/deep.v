module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	mut p := same(holder.pointer())
	unsafe {
		p.id = 20
	}
	q := p
	copied := *q
	list := [p]
	println('${q.id} ${copied.text()} ${list[0].label} ${zone.count()}')
}
