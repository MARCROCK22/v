module main

import holder
import draw.shapes

fn same[T](value T) T {
	return value
}

fn main() {
	mut s := holder.get()
	rename := fn [mut s] () string {
		s.label += '!'
		return s.label
	}
	mut c := s
	c.id++
	println('${rename()} ${c.id} ${shapes.count()}')

	mut d := same(holder.get())
	d.id++
	read := fn [d] () int {
		return d.id
	}
	println('${d.label} ${d.id} ${read()} ${shapes.count()}')
}
