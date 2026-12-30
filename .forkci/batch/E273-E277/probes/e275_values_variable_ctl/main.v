fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](m map[string]T) string {
	xs := m.values()
	return xs.map(name(it))[0]
}

fn main() {
	println(run({
		'a': 1
	}))
}
