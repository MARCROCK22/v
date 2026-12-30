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
	h := Holder[[]int]{[1]}
	return h.of_array[[]int, string]('x')
}

fn main() {
	println(top(1.5))
	println(top('s'))
}
