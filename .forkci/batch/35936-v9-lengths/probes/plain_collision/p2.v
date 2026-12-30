module main

import a.zone
import b.zone as other

fn same[T](value T) T {
	return value
}

fn main() {
	s := same(zone.Item{})
	t := same(other.Item{})
	print('[${s.a} ${t.b}] ')
}
