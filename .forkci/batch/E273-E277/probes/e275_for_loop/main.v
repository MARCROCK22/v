fn name[U](_ U) string {
	return U.name
}

fn same[U](x U) U {
	return x
}

fn run[T](m map[string]T) string {
	mut out := ''
	for s in m.values().map(name(it)) {
		out += s
	}
	return out
}

fn main() {
	println(run({
		'a': 1
	}))
}
