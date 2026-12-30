struct Point {
	x int
	y int
}

fn value_or[T](fallback T, value ?T) T {
	return value or { fallback }
}

fn main() {
	println(value_or(3, none))
	println(value_or('a', none))
	println(value_or('a', 'b'))
	println(value_or(Point{1, 2}, none).y)
	println(value_or([1, 2], none))
}
