fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		println([1, 2].map(|o| show(o)))
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
