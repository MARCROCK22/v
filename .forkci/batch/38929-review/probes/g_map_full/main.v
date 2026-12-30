struct Holder[T] {
	value T
}

struct Pair[A, B] {
	a A
	b B
}

fn (h Holder[[]T]) of_array[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[map[K]V]) of_map[U](_ U) string {
	return '${K.name},${V.name},${U.name}'
}

fn (p Pair[B, A]) swapped[U](_ U) string {
	return '${typeof(p.a).name},${typeof(p.b).name},${U.name}'
}

fn (p Pair[string, B]) partly[U](_ U) string {
	return '${B.name},${U.name}'
}

fn top[Z](_ Z) string {
	h := Holder[map[string]int]{{'a': 1}}
	return h.of_map[map[string]int, f64](1.5)
}

fn main() {
	println(top(1.5))
	println(top('s'))
}
