type Meters = int

struct Holder[T] {
mut:
	value T
}

struct Pair[A, B] {
	a A
	b B
}

fn (h Holder[T]) own[T]() string {
	return T.name
}

fn (h Holder[[]T]) of_array[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[[]T]) no_argument[U]() string {
	return '${T.name},${U.name}'
}

fn (mut h Holder[[]T]) of_mut[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h &Holder[[]T]) of_ref[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[[]T]) repeats[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[map[K]V]) of_map[U](_ U) string {
	return '${K.name},${V.name},${U.name}'
}

fn (h Holder[map[K]V]) two[U, W](_ U, _ W) string {
	return '${K.name},${V.name},${U.name},${W.name}'
}

fn (h Holder[Holder[T]]) nested[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[[]int]) concrete[U](_ U) string {
	return 'int,${U.name}'
}

fn (p Pair[string, B]) partly[U](_ U) string {
	return '${B.name},${U.name}'
}

fn (p Pair[A, []B]) mixed[U](_ U) string {
	return '${A.name},${B.name},${U.name}'
}

fn top[Z](_ Z) string {
	h := Holder[map[string]int]{{'a': 1}}
	return h.two[map[string]int, f64, bool](1.5, true)
}

fn main() {
	println(top(1.5))
	println(top('s'))
}
