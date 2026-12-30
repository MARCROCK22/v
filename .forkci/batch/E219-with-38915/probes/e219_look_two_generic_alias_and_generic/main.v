struct Holder[T] {
mut:
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

fn (h Holder[T]) get() T {
	return h.value
}

fn (mut h Holder[T]) set(value T) {
	h.value = value
}

type Boxed[T] = Holder[T]

struct Second[T] {}

fn (s Second[T]) name() string {
	return 'second'
}

struct Both {
	Boxed[string]
	Second[int]
}

fn main() {
	println(Both{}.name())
}
