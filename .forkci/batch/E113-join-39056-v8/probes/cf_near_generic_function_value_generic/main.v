struct P {
	a int
	b string
}

fn name_of[T](x T) string {
	return '${T.name}:${x}'
}

fn run[A](_ A) {
	$for field in A.fields {
		f := name_of[int]
		println(field.name + ' ' + f(1))
	}
}

fn main() {
	run(P{1, 'b'})
}
