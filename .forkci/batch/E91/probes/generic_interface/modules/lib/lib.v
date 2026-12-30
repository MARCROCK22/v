module lib

pub interface Get[T] {
	get() T
}

pub fn used() int {
	return 1
}

pub fn unused(g Get[int]) int {
	return g.get()
}
