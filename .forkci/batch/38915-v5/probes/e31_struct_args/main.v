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

struct Item {
	n int
}

enum Color {
	red
}

struct Outer[A, B] {
	Holder[B]
	a A
}

fn main() {
	println(Outer[Item, ?int]{}.names(Item{}))
	println(Outer[?int, Item]{}.names(Item{}))
	println(Outer[int, Color]{}.names(Color.red))
	println(Outer[int, map[string]Item]{}.names(1))
	println(Outer[int, Holder[Item]]{}.names(1))
	println(Outer[int, &Item]{}.names[&Item](&Item{}))
}
