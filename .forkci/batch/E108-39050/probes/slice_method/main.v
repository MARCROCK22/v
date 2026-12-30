struct H[T] {
	v T
}

fn (h H[T]) all() []T {
	return [h.v, h.v]
}

fn main() {
	println(H[int]{1}.all()[..1].str())
}
