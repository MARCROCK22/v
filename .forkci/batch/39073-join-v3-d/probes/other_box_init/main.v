fn kind[T](x T) string {
	_ = x
	return T.name
}

struct Box[T] {
	v T
}

fn run[T](o ?T) {
	if o != none {
		b := Box{
			v: o
		}
		println(b.v)
		println(kind(b.v))
	}
}

fn main() {
	run(?int(3))
}
