struct Box[T] {
	v T
}

fn (b Box[T]) with(x T) Box[T] {
	return Box[T]{
		v: x
	}
}

fn (b Box[T]) name() string {
	return T.name
}

fn (b Box[T]) get() T {
	return b.v
}

fn (b Box[T]) kind[U](u U) string {
	return '${T.name},${U.name},${u}'
}

struct Shop[T] {
	item T
}

fn (s Shop[T]) box() Box[T] {
	return Box{
		v: s.item
	}.with(s.item)
}

fn main() {
	println(Shop[int]{1}.box().name())
	println(Shop[string]{'a'}.box().name())
}
