module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	box := same(holder.box())
	far := same(holder.shared_box())
	println('${box.get()} ${far.get().label} ${far.value.id} ${zone.Box[int]{}.other.len}')
}
