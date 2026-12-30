struct Holder[T] {
	value T
}

fn (h Holder[T]) name() string {
	return T.name
}

type Boxed[T] = Holder[T]
type Texts = Holder[string]

struct Outer {
	Texts
}

fn main() {
	o := Outer{}
	println(o.name())
}
