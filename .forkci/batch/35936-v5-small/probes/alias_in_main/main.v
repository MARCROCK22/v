module main

import holder
import c.other as zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut s := holder.get()
	rename := fn [mut s] () string {
		s.label += '!'
		return s.label
	}
	mut c := same(s)
	c.id++
	println('${rename()} ${c.id} ${zone.f()}')
}
