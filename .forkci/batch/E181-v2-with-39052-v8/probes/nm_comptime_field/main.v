struct Row {
	a []int
	b []string
}

fn kind[U](x U) string {
	return '${U.name} ${x}'
}

fn run[T](x T) {
	$for field in T.fields {
		println(x.$(field.name).map(kind(it)))
	}
}

fn main() {
	run(Row{[1], ['q']})
}
