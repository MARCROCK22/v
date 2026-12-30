struct Point {
	x int
	y int
}

fn value_or[T](value ?T, fallback T) T {
	return value or { fallback }
}

fn main() {
	p := Point{1, 2}
	names := ['a', 'b']
	small := u8(200)
	println(value_or(none, p).y)
	println(value_or(none, names))
	println(value_or(none, small))
	println(value_or(none, {
		'k': 5
	})['k'])
	println(value_or(none, `x`))
}
