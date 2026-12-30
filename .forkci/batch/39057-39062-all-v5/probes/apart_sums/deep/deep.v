module deep

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

pub fn run() {
	for first in [true, false] {
		value := same(holder.either(first))
		text := match value {
			int { 'int ${value}' }
			else { 'shared' }
		}
		println('${text} ${value is int}')
	}
	println(zone.count())
}
