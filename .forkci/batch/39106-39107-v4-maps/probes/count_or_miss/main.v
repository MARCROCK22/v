fn load() map[string]int {
	println('load')
	return {
		'k': 1
	}
}

const table = load()
const x = table['z'] or { 7 }

fn main() {
	println(x)
}
