import boxes

struct Holder[T] {
	other T
}

fn (h Holder[T]) kind[U]() string {
	return 'main ${T.name},${U.name}'
}

type Boxed[T] = Holder[T]

fn make() Boxed[string] {
	return Boxed[string]{}
}

fn main() {
	println(boxes.make().kind[bool]())
	println(make().kind[bool]())
}
