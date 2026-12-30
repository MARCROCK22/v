module zone

import lib.zone

fn same[T](value T) T {
	return value
}

fn test_next() {
	mut s := State{}
	x := s.number or {
		s.list << zone.number()
		s.list[0]
	}
	assert same(x) == 2
	assert s.list == [2]
	assert zone.limit == 5
	assert limit == 77
}
