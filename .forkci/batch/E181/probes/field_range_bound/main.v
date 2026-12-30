struct Point {
	a u8
	b i64
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	$for field in T.fields {
		for v in x.$(field.name) .. 5 {
			println(kind(v))
		}
	}
}

fn main() {
	run(Point{4, 4})
}
