fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		f := fn () string {
			o := ?int(5)
			return show(o)
		}
		println(f())
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
