type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

interface Shown {
	str() string
}

fn text(value Shown) string {
	return value.str()
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn main() {
	println(text(Holder[Id]{Id(2)}.get()))
}
