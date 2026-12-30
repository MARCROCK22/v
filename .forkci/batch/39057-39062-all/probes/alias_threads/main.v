module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	t := spawn holder.get()
	value := t.wait()
	ch := chan int{cap: 1}
	ch <- value.id
	got := <-ch
	println('${value.label} ${got} ${zone.count()}')
}
