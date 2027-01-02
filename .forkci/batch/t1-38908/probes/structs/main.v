type Id = int

fn name[T](_ T) string {
	return T.name
}

fn same[T](x T) T {
	return x
}

fn list[T](x T) []T {
	return [x]
}

struct Box[T] {
	item T
}

fn box[T](x T) Box[T] {
	return Box[T]{
		item: x
	}
}

fn (b Box[T]) get() T {
	return b.item
}

fn (b Box[T]) all() []T {
	return [b.item]
}

fn main() {
	b := box(Id(1))
	println(name(b.get()))
	println(name(b.all()))
	println(name(box(Id(1)).item))
	println(name(box(Id(1)).get()))
	println(name(box(Id(1)).all()))
}
