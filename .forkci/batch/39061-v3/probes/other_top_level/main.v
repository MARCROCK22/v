module main

import holder
import draw.shapes as zone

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
	println('${rename()} ${c.id} ${zone.count()}')
}
