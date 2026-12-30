struct Box[T] {
	v T
}

fn in_box[T](x T, b Box[T]) string {
	_ = x
	_ = b
	return T.name
}

fn run[T](o ?T, b Box[?T]) {
	if o != none {
		println(in_box(o, b))
	}
}

fn main() {
	run(?int(3), Box[?int]{
		v: 3
	})
}
