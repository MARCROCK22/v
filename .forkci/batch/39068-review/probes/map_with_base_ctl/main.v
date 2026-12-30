struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn named[T](old map[string]Vec[T]) map[string]Vec[T] {
	return {
		...old
		'b': vec(T(1.0), T(2.5))
	}
}

fn main() {
	a := named({
		'a': vec(f32(3.0), 4.5)
	})
	println('${a['a'].y} ${a['b'].y}')
	b := named({
		'a': vec(f64(3.0), 4.5)
	})
	println('${b['a'].y} ${b['b'].y}')
}
