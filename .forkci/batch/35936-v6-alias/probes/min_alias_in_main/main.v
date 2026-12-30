module main

import holder
import c.other as zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut s := same(holder.get())
	s.a++
	println('${s.a} ${zone.Item{3}.b}')
}
