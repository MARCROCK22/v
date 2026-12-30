fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](m map[string]T) string {
	return m.values().map(name(it)).join(',')
}

fn main() {
	println(run({
		'a': 1
	}))
}
