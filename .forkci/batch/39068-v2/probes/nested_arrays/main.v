struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn filled[T](x T, n int) []T {
	return []T{len: n, init: x}
}

fn grid[T]() [][]Vec[T] {
	return [[vec(1.0, 2.5)], [vec(3.0, 4.5), vec(5.0, 6.5)]]
}

fn rows[T]() [][]T {
	return [filled(1.5, 2), filled(2.5, 1)]
}

fn main() {
	g := grid[f32]()
	println('${g[0][0].y} ${g[1][0].x} ${g[1][1].y}')
	println(rows[f32]())
	println(rows[f64]())
}
