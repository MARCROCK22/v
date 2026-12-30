struct Holder[T] {
	value T
}

fn (h Holder[T]) kind[U]() string {
	return '${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

type Name = string

struct Shelf {
	box Boxed[Name]
}

fn main() {
	println(Shelf{}.box.kind[bool]())
	println(Boxed[Name]{}.kind[u8]())
}
