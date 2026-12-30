struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn direct[T]() Vec[T] {
	wide := fn () Vec[f64] {
		return vec(1.0, 2.5)
	}
	println(wide().y)
	return vec(3.0, 4.5)
}

fn listed[T]() []Vec[T] {
	whole := fn () []Vec[int] {
		return [vec(1, 2)]
	}
	wide := fn () []Vec[f64] {
		return [vec(1.0, 2.5)]
	}
	println('${whole()[0].y} ${wide()[0].y}')
	return [vec(3.0, 4.5)]
}

fn option_in_closure[T](x T) ?T {
	f := fn () ?int {
		return none
	}
	println(f() or { -1 })
	return x
}

fn main() {
	println(vec(f32(1), 2).x)
	println(direct[f32]().y)
	println(listed[f32]()[0].y)
	println(option_in_closure('text') or { 'none' })
}
