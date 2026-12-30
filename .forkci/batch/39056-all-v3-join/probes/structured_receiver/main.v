struct Row[T] {
	items T
}

fn (r Row[[]T]) with[U](_ U) string {
	return '${T.name},${U.name}'
}

fn main() {
	r := Row[[]int]{[3, 4]}
	f := r.with[[]int, string]
	println(f('y'))
	g := r.with[string]
	println(g('y'))
}
