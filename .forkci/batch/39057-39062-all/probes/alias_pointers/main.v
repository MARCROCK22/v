module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut p := same(holder.pointer())
	unsafe {
		p.id = 20
	}
	q := p
	copied := *q
	list := [p]
	println('${q.id} ${copied.text()} ${list[0].label} ${zone.count()}')
}
