type Id = int

struct Holder[T] {
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) own[T]() string {
	return T.name
}

fn (h Holder[T]) both[T, U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) both2[U, T](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) conv[U]() string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) zero[U]() U {
	return U{}
}

fn top[A](_ A) {
	h := Holder[[]int]{[1]}
	println(h.names[[]int, map[string]int]({"a": 1}))
	println(h.names[[]int, []int]([1]))
	println(h.names[[]string](["a"]))
}
fn main() {
	top(1.5)
	top('s')
}
