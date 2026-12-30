fn name[U](_ U) string {
	return U.name
}

fn run(m map[string]int) string {
	return m.values().map(name(it))[0]
}

fn main() {
	println(run({
		'a': 1
	}))
}
