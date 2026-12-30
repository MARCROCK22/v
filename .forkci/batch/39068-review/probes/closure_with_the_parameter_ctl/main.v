struct Vec[T] {
	x T
	y T
}

fn vec[T](x T, y T) Vec[T] {
	return Vec[T]{x, y}
}

fn text[T](list []Vec[T]) string {
	return list.map('${it.x}/${it.y}').join(' ')
}

fn listed[T](x T) []Vec[T] {
	f := fn [x] () []Vec[T] {
		return [vec(x, T(2.5)), vec(T(1.0), T(3.5))]
	}
	return f()
}

fn main() {
	println(text(listed(f32(7.5))))
	println(text(listed(8.5)))
}
