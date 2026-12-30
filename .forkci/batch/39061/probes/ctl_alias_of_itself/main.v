module main

import holder
import maps.zone as zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut c := same(holder.get())
	c.id++
	read := fn [c] () int {
		return c.id
	}
	println('${c.label} ${c.id} ${read()} ${zone.limit}')
}
