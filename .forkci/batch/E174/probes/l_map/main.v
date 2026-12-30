fn table() ?map[string]int {
	return {
		'k': 3
	}
}

fn run(x ?map[string]int) {
	if x != none {
		println(x['k'])
	}
}

fn main() {
	run(table())
}
