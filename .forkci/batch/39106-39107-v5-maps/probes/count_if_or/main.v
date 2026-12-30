fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

fn yes() bool {
	return true
}

const table = load()
const x = if yes() { table['k'] or { 7 } } else { 0 }

fn main() {
	println(x)
}
