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
	println(value_or[Point](none, p).y)
	println(value_or[[]string](none, names))
	println(value_or[u8](none, small))
	println(value_or[map[string]int](none, {
		'k': 5
	})['k'])
	println(value_or[rune](none, `x`))
}
