module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	near := same(zone.Shared{1.5})
	far := same(holder.get())
	add := fn [near, far] () string {
		return '${near.text()} ${far.text()}'
	}
	lists := [same([near]).len, same([far, far]).len]
	println('${add()} ${lists} ${sizeof(zone.Shared)}')
}
