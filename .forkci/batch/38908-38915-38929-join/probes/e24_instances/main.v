struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) names[U](_ U) string {
	return '${T.name},${U.name}'
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

struct Outer[A, B] {
	Holder[B]
	a A
}

fn main() {
	println(Outer[int, string]{}.names(1))
	println(Outer[string, int]{}.names(1))
	println(Outer[int, int]{}.names('a'))
	println(Outer[string, string]{}.names('a'))
	println(Holder[string]{}.names(1))
	println(Holder[int]{}.names(1))
}
