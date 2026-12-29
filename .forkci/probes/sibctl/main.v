module main

import lib.app.area

fn same[T](value T) T {
	return value
}

fn main() {
	for line in same(area.report()) {
		println(line)
	}
}
