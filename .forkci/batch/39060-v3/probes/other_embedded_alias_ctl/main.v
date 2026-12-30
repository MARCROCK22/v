struct Holder[T] {
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

struct Outer {
	Holder[string]
}

fn main() {
	o := Outer{}
	println(o.name())
}
