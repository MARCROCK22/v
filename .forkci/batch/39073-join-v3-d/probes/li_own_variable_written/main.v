fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		f := fn () string {
			mut o := ?int(5)
			o = none
			return show(o)
		}
		println(f())
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
