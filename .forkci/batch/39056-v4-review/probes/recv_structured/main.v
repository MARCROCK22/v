struct Row[T] {
	items T
}

fn (r Row[[]T]) with[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (r Row[map[K]V]) entry[U](_ U) string {
	return '${K.name},${V.name},${U.name}'
}

fn run[A](a A) {
	r := Row[[]A]{[a]}
	f := r.with[int]
	println(f(1))
	m := Row[map[string]A]{{
		'k': a
	}}
	g := m.entry[A]
	println(g(a))
}

fn main() {
	run(1.5)
	run('s')
}
