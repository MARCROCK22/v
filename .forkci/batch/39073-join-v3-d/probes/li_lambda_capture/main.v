fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		println([1].map(|n| show(o)))
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
