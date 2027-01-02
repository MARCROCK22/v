type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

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

fn same[T](x T) T {
	return x
}

fn wrap[T](x T) {
	println(same(x))
	println(same[T](x))
	println(Holder[T]{x}.get())
}

fn main() {
	println(same[Id](Id(1)))
	println(same(Id(2)))
	wrap(Id(3))
	wrap(Tag('ok'))
	wrap(4)
}
