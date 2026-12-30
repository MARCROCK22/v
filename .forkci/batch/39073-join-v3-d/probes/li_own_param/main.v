fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		f := fn (o ?int) string {
			return show(o)
		}
		println(f(5))
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
