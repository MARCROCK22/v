fn name[U](_ U) string {
	return U.name
}

fn run[T](m map[string]T) string {
	return m.values().map(name(it))[0]
}

fn main() {
	println(run({
		'a': 1
	}))
}
