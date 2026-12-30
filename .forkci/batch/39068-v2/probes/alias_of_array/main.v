struct Vec[T] {
	x T
}

type Vecs = []Vec[f32]

fn vec[T](x T) Vec[T] {
	return Vec[T]{x}
}

fn listed[T](x T) Vecs {
	return [vec(1.5), vec(2.5)]
}

fn main() {
	println(listed(1)[1].x)
}
