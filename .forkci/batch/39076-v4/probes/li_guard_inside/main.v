fn show[T](x T) string {
	return T.name
}

fn run[T](o ?T) {
	if o != none {
		f := fn (o ?int) string {
			if o != none {
				return show(o)
			}
			return 'none'
		}
		println(f(5))
		println(show(o))
	}
}

fn main() {
	run(?string('a'))
}
