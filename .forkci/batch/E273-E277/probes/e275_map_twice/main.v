fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](m map[string]T) int {
	return m.values().map(name(it)).map(it.len)[0]
}

fn main() {
	println(run({
		'a': 1
	}))
}
