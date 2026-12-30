struct Fields {
	n int
	s string
}

fn pair[T](x T) []T {
	return [x, x]
}

fn run[T](v T) {
	$for field in T.fields {
		t := spawn pair(v.$(field.name))
		println(t.wait())
	}
}

fn main() {
	run(Fields{1, 's'})
}
