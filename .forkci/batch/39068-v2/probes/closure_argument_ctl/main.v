struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn first(f fn () Vec[f64]) Vec[f64] {
	return f()
}

fn all(f fn () []Vec[f64]) []Vec[f64] {
	return f()
}

fn whole(f fn () []Vec[int]) []Vec[int] {
	return f()
}

fn direct[T]() Vec[T] {
	println(first(fn () Vec[f64] {
		return vec(1.0, 2.5)
	}).y)
	return vec(3.0, 4.5)
}

fn listed[T](x T) []T {
	a := whole(fn () []Vec[int] {
		return [vec(1, 2)]
	})
	b := all(fn () []Vec[f64] {
		return [vec(1.0, 2.5)]
	})
	println('${a[0].y} ${b[0].y}')
	return [x]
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
	println(listed[f32](4.5)[0])
	println(option_in_closure('text') or { 'none' })
}
