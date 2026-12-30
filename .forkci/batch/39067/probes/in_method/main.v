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

fn (b Box[T]) again() string {
	return Box{
		v: b.v
	}.name()
}

fn main() {
	println(Box[int]{1}.again())
	println(Box[string]{'a'}.again())
}
