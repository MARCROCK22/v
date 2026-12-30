struct P {
	a int
	b string
}

fn name_of[T](x T) string {
	return '${T.name}:${x}'
}

fn main() {
	f := name_of[int]
	$for field in P.fields {
		println(field.name + ' ' + f(1))
	}
}
