struct Holder[T] {
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

type Boxed[T] = Holder[T]

struct Outer {
	Boxed[string]
}

fn main() {
	o := Outer{}
	println(o.name())
}
