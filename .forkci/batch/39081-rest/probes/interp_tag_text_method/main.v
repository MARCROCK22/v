type Tag = string

fn (t Tag) str() string {
	return '#' + string(t)
}

struct Holder[T] {
	value T
}

fn (h Holder[T]) get() T {
	return h.value
}

fn main() {
	println('a ${Holder[Tag]{Tag('b')}.get()} c')
}
