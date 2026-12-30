fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](m map[string]T) T {
	return m.values().map(same(it))[0]
}

fn main() {
	println(run({
		'a': 1
	}))
}
