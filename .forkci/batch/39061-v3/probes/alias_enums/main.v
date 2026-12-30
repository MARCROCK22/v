module main

import holder
import draw.shapes as zone

fn same[T](value T) T {
	return value
}

fn main() {
	level := same(holder.level())
	text := match level {
		.low { 'l' }
		.high { 'h' }
	}
	number := same(holder.number())
	println('${int(level)} ${text} ${level} ${number + 1} ${int(zone.Level.high)}')
}
