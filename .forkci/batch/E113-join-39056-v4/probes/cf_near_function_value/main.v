struct P {
	a int
	b string
}

fn name_of[T](x T) string {
	return '${T.name}:${x}'
}

fn main() {
	$for field in P.fields {
		f := name_of[int]
		println(field.name + ' ' + f(1))
	}
}
