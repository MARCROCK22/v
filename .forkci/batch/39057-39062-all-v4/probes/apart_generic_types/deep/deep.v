module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	box := same(holder.box())
	far := same(holder.shared_box())
	println('${box.get()} ${far.get().label} ${far.value.id} ${zone.Crate[int]{}.other.len}')
}
