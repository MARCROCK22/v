struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn count[T](x T) string {
	f := fn () ![]Vec[T] {
		return [vec(T(1.0), T(2.5))]
	}
	list := f() or { return 'error' }
	g := fn (n int) string {
		return 'n ${n}'
	}
	return '${x} ${list[0].y} ${g(3)}'
}

fn main() {
	println(count(f32(7.5)))
	println(count(8.5))
}
