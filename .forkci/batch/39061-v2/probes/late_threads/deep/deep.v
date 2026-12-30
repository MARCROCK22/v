module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	t := spawn holder.get()
	value := t.wait()
	ch := chan int{cap: 1}
	ch <- value.id
	got := <-ch
	println('${value.label} ${got} ${zone.count()}')
}
