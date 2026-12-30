fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		f := fn [o] [T]() string {
			return show(o)
		}
		println(f())
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
