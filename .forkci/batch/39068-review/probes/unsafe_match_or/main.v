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

fn lookup[T](ok bool) ?[]Vec[T] {
	if ok {
		return [vec(5.0, 6.5)]
	}
	return none
}

fn listed[T](n int) []Vec[T] {
	if n == 1 {
		return unsafe { [vec(1.0, 2.5)] }
	}
	if n == 2 {
		return lookup[T](false) or { [vec(3.0, 4.5)] }
	}
	return match n {
		3 { [vec(7.0, 8.5)] }
		else { lookup[T](true) or { [] } }
	}
}

fn main() {
	for n in 1 .. 5 {
		println(text(listed[f32](n)) + ' ' + text(listed[f64](n)))
	}
}
