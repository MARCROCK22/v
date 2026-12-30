struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn named[T]() map[string]Vec[T] {
	return {
		'a': vec(1.0, 2.5)
		'b': vec(3.0, 4.5)
	}
}

fn lists[T]() map[int][]Vec[T] {
	return {
		1: [vec(1.0, 2.5)]
		2: [vec(3.0, 4.5), vec(5, 6)]
	}
}

fn main() {
	m := named[f32]()
	println('${m['a'].x} ${m['a'].y} ${m['b'].x} ${m['b'].y}')
	l := lists[f32]()
	println('${l[1][0].y} ${l[2][0].x} ${l[2][1].y}')
	n := named[f64]()
	println('${n['a'].x} ${n['b'].y}')
}
