struct Point {
	x int
	y int
}

fn value_or[T](fallback T, value ?T) T {
	return value or { fallback }
}

fn main() {
	println(value_or[int](3, none))
	println(value_or[string]('a', none))
	println(value_or[string]('a', 'b'))
	println(value_or[Point](Point{1, 2}, none).y)
	println(value_or[[]int]([1, 2], none))
}
