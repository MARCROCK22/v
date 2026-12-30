module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	println('${holder.get() == same(holder.get())} ${holder.list() == holder.list()} ${holder.list().index(holder.get())} ${zone.count()}')
}
