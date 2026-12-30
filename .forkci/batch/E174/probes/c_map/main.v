fn table() ?map[string]int {
	return {
		'k': 3
	}
}

const x = table()

fn run() {
	if x != none {
		println(x['k'])
	}
}

fn main() {
	run()
}
