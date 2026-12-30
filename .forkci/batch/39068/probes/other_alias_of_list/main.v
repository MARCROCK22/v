type Floats = []f32

fn filled[T](x T, n int) []T {
	return []T{len: n, init: x}
}

fn floats[T](x T) Floats {
	return filled(1.5, 2)
}

fn main() {
	println(floats(1)[1])
}
