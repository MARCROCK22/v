import os

// The map holds how often the function was called.
fn load() map[string]int {
	n := os.getenv('REPRO_LOADS').int() + 1
	os.setenv('REPRO_LOADS', n.str(), true)
	return {
		'k': n
	}
}

const table = load()
const x = table['k']

fn main() {
	println(table['k'])
	println(x)
	println(x == table['k'])
}
