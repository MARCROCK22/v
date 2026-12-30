module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	one := holder.maybe(true) or { holder.get() }
	if two := same(holder.maybe(true)) {
		println('${one.id} ${two.label}')
	}
	three := holder.result(false) or {
		println(err)
		*holder.pointer()
	}
	mut held := holder.maybe(false)
	println(held == none)
	held = holder.get()
	value := held or { return }
	println('${three.label} ${value.id} ${zone.count()}')
}
