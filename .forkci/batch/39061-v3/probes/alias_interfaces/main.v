module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	named := same(holder.named())
	list := [holder.named(), named]
	println('${named.text()} ${list[0].text()} ${zone.count()}')
}
