struct Bag[T] {
	items []T
}

fn bag[T](items ...T) Bag[T] {
	return Bag[T]{items.clone()}
}

fn listed[T]() []Bag[T] {
	return [bag(1.0, 2.5, 3), bag(4, 5)]
}

fn mixed[T](x T) []Bag[T] {
	return [bag(1, x)]
}

fn direct[T]() Bag[T] {
	return bag(1, 2)
}

fn main() {
	println(listed[f32]()[0].items)
	println(listed[f32]()[1].items)
	println(mixed(f32(2.5))[0].items)
	println(mixed(u8(9))[0].items)
	println(direct[i64]().items)
}
