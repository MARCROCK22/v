module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	named := same(holder.named())
	list := [holder.named(), named]
	println('${named.text()} ${list[0].text()} ${zone.count()}')
}
