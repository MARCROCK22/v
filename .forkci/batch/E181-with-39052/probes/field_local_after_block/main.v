struct Point {
	ok   bool
	text string
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	if true {
		v := 7
		println(v)
	}
	$for field in T.fields {
		v := x.$(field.name)
		println(kind(v))
	}
}

fn main() {
	run(Point{true, 'q'})
}
