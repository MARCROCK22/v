struct Vec[T] {
	x T
}

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn try_vec[T](x T) !Vec[T] {
	return Vec[T]{x}
}

fn maybe[T](some bool) ?[]Vec[T] {
	if !some {
		return none
	}
	return [vec(1.5)]
}

fn result[T](ok bool) ![]Vec[T] {
	if !ok {
		return error('no')
	}
	return [try_vec(2.5)!, vec(3.5)]
}

fn main() {
	println((maybe[f32](true) or { panic('none') })[0].x)
	if _ := maybe[f32](false) {
		println('some')
	} else {
		println('none')
	}
	r := result[f32](true) or { panic(err) }
	println('${r[0].x} ${r[1].x}')
	result[f32](false) or { println(err) }
}
