module deep

import holder
import draw.zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	mut s := holder.get()
	rename := fn [mut s] () string {
		s.label += '!'
		return s.label
	}
	mut c := s
	c.id++
	println('${rename()} ${c.id} ${zone.count()}')

	mut d := same(holder.get())
	d.id++
	read := fn [d] () int {
		return d.id
	}
	println('${d.label} ${d.id} ${read()} ${zone.count()}')
}
