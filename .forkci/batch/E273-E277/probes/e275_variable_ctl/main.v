fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](m map[string]T) string {
	names := m.values().map(name(it))
	return names[0]
}

fn main() {
	println(run({
		'a': 1
	}))
}
