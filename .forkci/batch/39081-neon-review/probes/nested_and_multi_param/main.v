type Id = int

fn (i Id) str() string {
	return 'Id(${int(i)})'
}

fn (a Id) + (b Id) Id {
	return Id(int(a) + int(b) + 10)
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

fn first[A, B](a A, b B) A {
	return a
}

fn second[A, B](a A, b B) B {
	return b
}

fn main() {
	println(first(Id(1), Tag('a')))
	println(second(Id(1), Tag('a')))
	println(same(first(Id(2), 9)))
	println(Holder[Id]{3}.get() + same(Id(4)))
}
