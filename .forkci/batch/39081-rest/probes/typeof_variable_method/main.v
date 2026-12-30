type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn main() {
	x := Holder[Id]{Id(2)}.get()
	println(typeof(x).name)
}
