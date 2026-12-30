module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	make := same(holder.maker())
	made := make(11)
	one, two := holder.pair()
	run := fn [make] (id int) string {
		return make(id).text()
	}
	println('${made.id} ${one.label} ${two} ${run(12)} ${zone.count()}')
}
