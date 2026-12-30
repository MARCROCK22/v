struct Holder[T] {
mut:
	value T
}

type Boxed[T] = Holder[T]

fn (b Boxed[T]) own[T, U]() string {
	return 'own ${T.name},${U.name}'
}

fn make() Boxed[string] {
	return Boxed[string]{}
}

fn main() {
	b := Boxed[string]{}
	println(b.own[string, int]())
	println(make().own[string, bool]())
}
